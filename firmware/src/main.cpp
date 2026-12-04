// =====================================================================
// TT-Robot DIY — Firmware v0 (Bancada do Lancador — Fase 1.6)
// Versao 0.1 — 02/12/2026
// Mapa de pinos conforme docs/eletrica-e-pinagem.md (v8.0):
//   - ESC 1 (roda sup. 65,3°, DEC-047):  GPIO 16
//   - ESC 2 (roda esq. 185,3°, DEC-047): GPIO 17
//   - ESC 3 (roda inf. 305,3°, DEC-047): GPIO 18
//
// Seguranca (AIMY + docs/plano-macro.md):
//   - Nunca religa motores automaticamente no boot/reset.
//   - Partida escalonada (400 ms entre motores) contra OCP da fonte 10 A.
//   - Rampa de aceleracao >= 0,8 s (0 -> 100%).
//   - Espera de 3,0 s apos armar antes de indicar estado PRONTO.
//   - Teto padrao 60% (~4.500 rpm fica na faixa 35-45%); desbloqueio manual.
// =====================================================================

#include <Arduino.h>
#include <WiFi.h>
#include <WebServer.h>

// ---------------- Pinos (docs/eletrica-e-pinagem.md v8.0) ----------------
static constexpr uint8_t ESC_PINS[3] = {16, 17, 18};
static constexpr uint8_t ESC_CH[3]   = {0, 1, 2};

// PWM 200 Hz (periodo 5000 us), resolucao 14 bits (0..16383) -> passo ~0,305 us
static constexpr uint32_t PWM_FREQ_HZ   = 200;
static constexpr uint8_t  PWM_RES_BITS  = 14;
static constexpr uint32_t PWM_PERIOD_US = 1000000UL / PWM_FREQ_HZ; // 5000 us
static constexpr uint16_t ESC_MIN_US    = 1000;
static constexpr uint16_t ESC_MAX_US    = 2000;

// ---------------- Parametros de seguranca ----------------
static constexpr float    RAMP_PCT_PER_SEC   = 125.0f; // 0 -> 100% em 0,80 s (>= 0,5 s AIMY)
static constexpr uint32_t STAGGER_MS         = 400;    // defasagem na partida entre motores
static constexpr uint32_t ARM_WAIT_MS        = 3000;   // espera de 3 s apos armar (AIMY)
static constexpr float    SAFE_CAP_PCT       = 60.0f;  // teto padrao seguro

// ---------------- Wi-Fi AP de bancada ----------------
static const char* AP_SSID = "TT-Robot-Bancada";
static const char* AP_PASS = "ttrobot123";

WebServer server(80);

// ---------------- Estado ----------------
enum class State : uint8_t { DISARMED = 0, ARMING_WAIT = 1, READY = 2 };

State    sysState      = State::DISARMED;
uint32_t armStartMs    = 0;
uint32_t lastTickMs    = 0;
bool     unlock100     = false;

float targetPct[3]  = {0.0f, 0.0f, 0.0f};
float currentPct[3] = {0.0f, 0.0f, 0.0f};

static uint32_t usToDuty(uint16_t us) {
    us = constrain(us, ESC_MIN_US, ESC_MAX_US);
    return (uint32_t)(((uint64_t)us * ((1UL << PWM_RES_BITS) - 1)) / PWM_PERIOD_US);
}

static void writeEscPct(uint8_t idx, float pct) {
    pct = constrain(pct, 0.0f, 100.0f);
    uint16_t us = ESC_MIN_US + (uint16_t)((pct / 100.0f) * (ESC_MAX_US - ESC_MIN_US));
    ledcWrite(ESC_CH[idx], usToDuty(us));
}

static void emergencyStop() {
    sysState = State::DISARMED;
    for (uint8_t i = 0; i < 3; i++) {
        targetPct[i]  = 0.0f;
        currentPct[i] = 0.0f;
        writeEscPct(i, 0.0f);
    }
}

static void updateMotors() {
    uint32_t now = millis();
    float dt = (now - lastTickMs) / 1000.0f;
    if (dt < 0.01f) return; // atualiza a ~100 Hz
    lastTickMs = now;

    if (sysState == State::DISARMED) {
        for (uint8_t i = 0; i < 3; i++) {
            currentPct[i] = 0.0f;
            writeEscPct(i, 0.0f);
        }
        return;
    }

    uint32_t elapsedArm = now - armStartMs;
    if (sysState == State::ARMING_WAIT && elapsedArm >= ARM_WAIT_MS) {
        sysState = State::READY;
    }

    float maxAllowed = unlock100 ? 100.0f : SAFE_CAP_PCT;
    float maxStep    = RAMP_PCT_PER_SEC * dt;

    for (uint8_t i = 0; i < 3; i++) {
        // Partida escalonada: motor i so comeca a subir apos i * STAGGER_MS
        float goal = (elapsedArm < (uint32_t)i * STAGGER_MS)
                         ? 0.0f
                         : constrain(targetPct[i], 0.0f, maxAllowed);

        float diff = goal - currentPct[i];
        if (fabsf(diff) <= maxStep) {
            currentPct[i] = goal;
        } else {
            currentPct[i] += (diff > 0.0f ? maxStep : -maxStep);
        }
        writeEscPct(i, currentPct[i]);
    }
}

// ---------------- Pagina Web (mobile-friendly) ----------------
static const char INDEX_HTML[] PROGMEM = R"rawliteral(
<!DOCTYPE html><html lang="pt-BR"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>TT-Robot — Bancada v0</title>
<style>
  body{font-family:system-ui,sans-serif;background:#111827;color:#f3f4f6;margin:0;padding:16px;max-width:480px;margin:auto}
  h1{font-size:1.25rem;margin:0 0 8px}
  .card{background:#1f2937;border-radius:12px;padding:14px;margin-bottom:12px}
  .stop{width:100%;padding:18px;font-size:1.2rem;font-weight:700;background:#dc2626;color:#fff;border:0;border-radius:12px;cursor:pointer;margin-bottom:12px}
  .btn{padding:10px 12px;border:0;border-radius:8px;background:#374151;color:#fff;font-weight:600;cursor:pointer;margin:4px 4px 0 0}
  .btn.arm{background:#059669} .btn.act{background:#2563eb}
  .row{display:flex;justify-content:space-between;align-items:center;margin:8px 0 2px}
  input[type=range]{width:100%}
  .badge{display:inline-block;padding:4px 10px;border-radius:999px;font-size:0.85rem;font-weight:700}
  .st0{background:#7f1d1d;color:#fecaca} .st1{background:#78350f;color:#fde68a} .st2{background:#064e3b;color:#a7f3d0}
</style></head><body>
<h1>TT-Robot — Bancada v0 (Fase 1.6)</h1>
<button class="stop" onclick="cmd('/stop')">PARAR TUDO</button>

<div class="card">
  <div class="row">
    <span>Estado: <span id="st" class="badge st0">DESARMADO</span></span>
    <button class="btn arm" onclick="cmd('/arm')">ARMAR (3s)</button>
  </div>
  <label style="font-size:0.85rem;display:block;margin-top:8px">
    <input type="checkbox" id="u100" onchange="setUnlock(this.checked)"> Liberar acima de 60% (usar óculos e capa!)
  </label>
</div>

<div class="card">
  <div class="row"><strong>M1 — Sup. (65,3°) [GPIO 16]</strong><span id="v0">0%</span></div>
  <input type="range" id="s0" min="0" max="60" value="0" oninput="sendMotors()">
  <div class="row"><strong>M2 — Esq. (185,3°) [GPIO 17]</strong><span id="v1">0%</span></div>
  <input type="range" id="s1" min="0" max="60" value="0" oninput="sendMotors()">
  <div class="row"><strong>M3 — Inf. (305,3°) [GPIO 18]</strong><span id="v2">0%</span></div>
  <input type="range" id="s2" min="0" max="60" value="0" oninput="sendMotors()">
</div>

<div class="card">
  <div style="font-size:0.85rem;margin-bottom:6px;color:#9ca3af">Presets de teste (bancada):</div>
  <button class="btn" onclick="preset(0,0,0)">0%</button>
  <button class="btn act" onclick="preset(25,25,25)">Sem efeito 25%</button>
  <button class="btn act" onclick="preset(40,20,20)">Topspin</button>
  <button class="btn act" onclick="preset(20,40,40)">Backspin</button>
  <button class="btn act" onclick="preset(30,42,18)">Side Esq.</button>
  <button class="btn act" onclick="preset(30,18,42)">Side Dir.</button>
</div>

<script>
const stNames=['DESARMADO','AGUARDANDO 3s...','PRONTO'];
function cmd(u){fetch(u).then(poll);}
function setUnlock(v){
  [0,1,2].forEach(i=>document.getElementById('s'+i).max=v?100:60);
  fetch('/unlock?v='+(v?1:0)).then(poll);
}
function sendMotors(){
  const a=s0.value,b=s1.value,c=s2.value;
  v0.textContent=a+'%'; v1.textContent=b+'%'; v2.textContent=c+'%';
  fetch(`/set?m0=${a}&m1=${b}&m2=${c}`);
}
function preset(a,b,c){s0.value=a;s1.value=b;s2.value=c;sendMotors();}
function poll(){
  fetch('/status').then(r=>r.json()).then(d=>{
    st.textContent=stNames[d.st]; st.className='badge st'+d.st;
    v0.textContent=`alvo ${d.t[0]}% (real ${d.c[0]}%)`;
    v1.textContent=`alvo ${d.t[1]}% (real ${d.c[1]}%)`;
    v2.textContent=`alvo ${d.t[2]}% (real ${d.c[2]}%)`;
    if(d.st===0){s0.value=0;s1.value=0;s2.value=0;}
  }).catch(()=>{});
}
setInterval(poll, 400); poll();
</script></body></html>
)rawliteral";

static void handleRoot()   { server.send_P(200, "text/html", INDEX_HTML); }
static void handleStop()   { emergencyStop(); server.send(200, "text/plain", "STOP"); }
static void handleArm() {
    if (sysState == State::DISARMED) {
        sysState   = State::ARMING_WAIT;
        armStartMs = millis();
    }
    server.send(200, "text/plain", "ARM");
}
static void handleUnlock() {
    unlock100 = (server.hasArg("v") && server.arg("v") == "1");
    if (!unlock100) {
        for (uint8_t i = 0; i < 3; i++) targetPct[i] = min(targetPct[i], SAFE_CAP_PCT);
    }
    server.send(200, "text/plain", unlock100 ? "100" : "60");
}
static void handleSet() {
    if (sysState == State::DISARMED) {
        server.send(409, "text/plain", "DISARMED");
        return;
    }
    float cap = unlock100 ? 100.0f : SAFE_CAP_PCT;
    if (server.hasArg("m0")) targetPct[0] = constrain(server.arg("m0").toFloat(), 0.0f, cap);
    if (server.hasArg("m1")) targetPct[1] = constrain(server.arg("m1").toFloat(), 0.0f, cap);
    if (server.hasArg("m2")) targetPct[2] = constrain(server.arg("m2").toFloat(), 0.0f, cap);
    server.send(200, "text/plain", "OK");
}
static void handleStatus() {
    char buf[160];
    snprintf(buf, sizeof(buf),
             "{\"st\":%u,\"t\":[%.0f,%.0f,%.0f],\"c\":[%.0f,%.0f,%.0f]}",
             (uint8_t)sysState,
             targetPct[0], targetPct[1], targetPct[2],
             currentPct[0], currentPct[1], currentPct[2]);
    server.send(200, "application/json", buf);
}

void setup() {
    Serial.begin(115200);
    // Configura LEDC em 1000 us (desarmado) imediatamente no boot
    for (uint8_t i = 0; i < 3; i++) {
        ledcSetup(ESC_CH[i], PWM_FREQ_HZ, PWM_RES_BITS);
        ledcAttachPin(ESC_PINS[i], ESC_CH[i]);
        writeEscPct(i, 0.0f);
    }
    emergencyStop();
    lastTickMs = millis();

    WiFi.mode(WIFI_AP);
    WiFi.softAP(AP_SSID, AP_PASS);
    Serial.print("TT-Robot Bancada v0 AP IP: ");
    Serial.println(WiFi.softAPIP());

    server.on("/",       handleRoot);
    server.on("/stop",   handleStop);
    server.on("/arm",    handleArm);
    server.on("/unlock", handleUnlock);
    server.on("/set",    handleSet);
    server.on("/status", handleStatus);
    server.begin();
}

void loop() {
    server.handleClient();
    updateMotors();
}
