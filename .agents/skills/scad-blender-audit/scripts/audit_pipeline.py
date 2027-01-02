#!/usr/bin/env python3
"""Pipeline portatil OpenSCAD CLI -> revisao/.cache_stl/ -> Blender headless.

Projetado para economia maxima de tokens:
- Logs brutos de OpenSCAD e Blender sao gravados em `revisao/.cache_audit/`.
- O stdout imprime apenas um boletim curto e objetivo para o `cad-auditor`.
- Compativel com Windows 11 e Linux (VM remota ou local).
- Respeita estritamente a DEC-036: STLs temporarios ficam apenas em `revisao/.cache_stl/`.
"""

from __future__ import annotations

import argparse
import glob
import json
import os
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

EMPTY_OPENSCAD_MARKERS = (
    "current top level object is empty",
    "top level object is empty",
)

SCAD_FATAL_MARKERS = (
    "parser error",
    "syntax error",
    "can't open include file",
    "can't open library",
    "ignoring unknown",
    "error:",
)

PECA_SELECTOR_RE = re.compile(r'peca\s*==\s*"([^"]+)"')
COMMENT_RE = re.compile(r"/\*.*?\*/|//[^\n]*", re.DOTALL)
INCLUDE_RE = re.compile(r"^\s*include\s*<([^>]+)>", re.MULTILINE)


def find_repo_root(start: Path) -> Path:
    cur = start.resolve()
    for candidate in (cur, *cur.parents):
        if (candidate / ".git").exists() or (candidate / "revisao").is_dir():
            return candidate
    return Path.cwd().resolve()


def find_openscad() -> str:
    env_bin = os.environ.get("OPENSCAD_BIN")
    if env_bin and Path(env_bin).exists():
        return env_bin

    # No Windows, preferir openscad.com (console wrapper) antes de openscad.exe
    candidates = ["openscad.com", "openscad", "openscad-nightly"] if os.name == "nt" else ["openscad", "openscad-nightly"]
    for name in candidates:
        found = shutil.which(name)
        if found:
            return found

    if os.name == "nt":
        win_paths = [
            r"C:\Program Files\OpenSCAD\openscad.com",
            r"C:\Program Files\OpenSCAD\openscad.exe",
            r"C:\Program Files (x86)\OpenSCAD\openscad.com",
            r"C:\Program Files (x86)\OpenSCAD\openscad.exe",
        ]
        for p in win_paths:
            if Path(p).exists():
                return p

    raise FileNotFoundError(
        "OpenSCAD nao encontrado no PATH. Instale o OpenSCAD ou defina a variavel OPENSCAD_BIN."
    )


def find_blender() -> str:
    env_bin = os.environ.get("BLENDER_BIN")
    if env_bin and Path(env_bin).exists():
        return env_bin

    found = shutil.which("blender")
    if found:
        return found

    if os.name == "nt":
        win_globs = sorted(
            glob.glob(r"C:\Program Files\Blender Foundation\Blender *\blender.exe"),
            reverse=True,
        )
        if win_globs:
            return win_globs[0]

    raise FileNotFoundError(
        "Blender nao encontrado no PATH. Instale o Blender ou defina a variavel BLENDER_BIN."
    )


def known_selectors(scad_path: Path, _seen: set | None = None) -> set[str]:
    """Seletores tratados no .scad e nos arquivos que ele inclui.

    Um seletor inexistente gera modelo vazio no OpenSCAD. Sem esta conferencia,
    um nome de teste digitado errado sairia como PASS_VAZIO.
    """
    seen = _seen if _seen is not None else set()
    path = scad_path.resolve()
    if path in seen or not path.exists():
        return set()
    seen.add(path)
    text = COMMENT_RE.sub("", path.read_text(encoding="utf-8", errors="ignore"))
    found = set(PECA_SELECTOR_RE.findall(text))
    for inc in INCLUDE_RE.findall(text):
        found |= known_selectors(path.parent / inc, seen)
    return found


def discover_selectors(scad_path: Path) -> tuple[list[str], list[str]]:
    """Autodetecta seletores imprimiveis e de teste caso o usuario use --auto."""
    text = COMMENT_RE.sub("", scad_path.read_text(encoding="utf-8", errors="ignore"))
    seen = []
    for match in PECA_SELECTOR_RE.findall(text):
        if match not in seen:
            seen.append(match)

    parts = []
    tests = []
    for sel in seen:
        low = sel.lower()
        if (
            low.startswith("t_")
            or low.startswith("b_t_")
            or low.startswith("bt_")
            or low.startswith("teste")
            or "colisao" in low
        ):
            tests.append(sel)
        elif low.endswith("_imp") or low in ("cima", "baixo", "peca", "placa", "gabarito"):
            parts.append(sel)
    return parts, tests


def run_openscad(openscad_bin: str, scad_path: Path, selector: str, out_stl: Path, log_path: Path, timeout_s: int) -> dict:
    if out_stl.exists():
        out_stl.unlink()

    cmd = [
        openscad_bin,
        "-o",
        str(out_stl),
        "-D",
        f'peca="{selector}"',
        str(scad_path),
    ]
    t0 = time.time()
    proc = subprocess.run(
        cmd,
        cwd=str(scad_path.parent),
        capture_output=True,
        text=True,
        timeout=timeout_s,
    )
    elapsed = round(time.time() - t0, 2)
    combined = (proc.stdout or "") + "\n" + (proc.stderr or "")
    log_path.write_text(combined, encoding="utf-8")

    low = combined.lower()
    is_empty = any(m in low for m in EMPTY_OPENSCAD_MARKERS)
    has_fatal = any(m in low for m in SCAD_FATAL_MARKERS)
    if is_empty and "warning:" in low:
        # Vazio acompanhado de aviso (ex.: import ausente) nao prova ausencia de colisao
        has_fatal = True
    stl_size = out_stl.stat().st_size if out_stl.exists() else 0

    return {
        "returncode": proc.returncode,
        "elapsed_s": elapsed,
        "is_empty": is_empty,
        "has_fatal": has_fatal,
        "stl_exists": out_stl.exists() and stl_size > 0,
        "stl_bytes": stl_size,
        "log": str(log_path),
    }


def run_blender_audit(
    blender_bin: str,
    blender_script: Path,
    stl_path: Path,
    out_json: Path,
    out_contact: Path | None,
    log_path: Path,
    max_dim: float,
    z_tol: float,
    overhang_deg: float,
    tile_size: int,
    samples: int,
    timeout_s: int,
) -> dict:
    cmd = [
        blender_bin,
        "--background",
        "--factory-startup",
        "--python-exit-code",
        "1",
        "--python",
        str(blender_script),
        "--",
        "--stl",
        str(stl_path),
        "--out-json",
        str(out_json),
        "--max-dim",
        str(max_dim),
        "--z-tol",
        str(z_tol),
        "--overhang-deg",
        str(overhang_deg),
        "--tile-size",
        str(tile_size),
        "--samples",
        str(samples),
    ]
    if out_contact is not None:
        cmd.extend(["--out-contact", str(out_contact)])

    proc = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout_s)
    combined = (proc.stdout or "") + "\n" + (proc.stderr or "")
    log_path.write_text(combined, encoding="utf-8")

    if proc.returncode != 0 or not out_json.exists():
        tail = "\n".join(combined.strip().splitlines()[-12:])
        raise RuntimeError(f"Blender falhou (rc={proc.returncode}). Log: {log_path}\n{tail}")

    return json.loads(out_json.read_text(encoding="utf-8"))


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Auditoria automatizada OpenSCAD -> .cache_stl/ -> Blender headless (TT-Robot)"
    )
    parser.add_argument("scad", help="Caminho do arquivo .scad em revisao/")
    parser.add_argument("--parts", nargs="*", default=[], help="Seletores imprimiveis (peca = ...)")
    parser.add_argument("--tests", nargs="*", default=[], help="Seletores de teste CGAL (devem sair VAZIO)")
    parser.add_argument("--auto", action="store_true", help="Autodetectar seletores no .scad se --parts/--tests vazios")
    parser.add_argument("--no-render", action="store_true", help="Pular render 2x2 (somente metricas + CGAL)")
    parser.add_argument("--render-dir", default="", help="Pasta de saida dos renders (padrao: revisao/renders)")
    parser.add_argument("--max-dim", type=float, default=240.0, help="Limite Bambu Lab A1 (mm)")
    parser.add_argument("--z-tol", type=float, default=0.05, help="Tolerancia Z=0 (mm)")
    parser.add_argument("--overhang-deg", type=float, default=50.0, help="Limite de overhang a partir da vertical (graus)")
    parser.add_argument("--tile-size", type=int, default=512, help="Tamanho de cada quadrante do contact sheet 2x2")
    parser.add_argument("--samples", type=int, default=16, help="Amostras Cycles CPU")
    parser.add_argument("--timeout", type=int, default=300, help="Timeout por execucao de OpenSCAD/Blender (s)")
    args = parser.parse_args()

    scad_path = Path(args.scad).resolve()
    if not scad_path.exists():
        print(f"ERRO: arquivo nao encontrado: {scad_path}")
        return 2

    repo_root = find_repo_root(scad_path)
    cache_stl_dir = repo_root / "revisao" / ".cache_stl"
    cache_audit_dir = repo_root / "revisao" / ".cache_audit" / scad_path.stem
    render_dir = Path(args.render_dir).resolve() if args.render_dir else (repo_root / "revisao" / "renders")

    cache_stl_dir.mkdir(parents=True, exist_ok=True)
    cache_audit_dir.mkdir(parents=True, exist_ok=True)
    if not args.no_render:
        render_dir.mkdir(parents=True, exist_ok=True)

    parts = list(args.parts)
    tests = list(args.tests)
    if args.auto or (not parts and not tests):
        auto_parts, auto_tests = discover_selectors(scad_path)
        if not parts:
            parts = auto_parts
        if not tests:
            tests = auto_tests

    if not parts and not tests:
        print("ERRO: nenhum seletor informado ou detectado. Use --parts e/ou --tests.")
        return 2

    missing = sorted(set(parts + tests) - known_selectors(scad_path))
    if missing:
        print(f"ERRO: seletor(es) inexistente(s) em {scad_path.name}: {', '.join(missing)}")
        print("Nada foi auditado. Um seletor inexistente sai vazio e pareceria aprovado.")
        return 2

    openscad_bin = find_openscad()
    blender_bin = find_blender() if parts else ""
    blender_script = Path(__file__).resolve().parent / "blender_check.py"

    overall_ok = True
    report = {
        "scad": str(scad_path.relative_to(repo_root)) if scad_path.is_relative_to(repo_root) else str(scad_path),
        "tests": [],
        "parts": [],
        "ok": True,
    }

    # 1) Testes booleanos CGAL (= VAZIO)
    for test_sel in tests:
        stl_tmp = cache_stl_dir / f"{scad_path.stem}__{test_sel}.stl"
        log_tmp = cache_audit_dir / f"openscad_test__{test_sel}.log"
        res = run_openscad(openscad_bin, scad_path, test_sel, stl_tmp, log_tmp, args.timeout)

        if res["has_fatal"]:
            status = "FAIL_SCAD_ERROR"
            ok = False
        elif res["is_empty"]:
            status = "PASS_VAZIO"
            ok = True
        elif not res["stl_exists"]:
            # Sem STL e sem a mensagem de modelo vazio: o OpenSCAD falhou, nao e aprovacao
            status = f"FAIL_SCAD_ERROR (rc={res['returncode']}, sem STL)"
            ok = False
        else:
            status = f"FAIL_COLISAO ({res['stl_bytes']} bytes)"
            ok = False

        if not ok:
            overall_ok = False

        report["tests"].append(
            {
                "selector": test_sel,
                "ok": ok,
                "status": status,
                "elapsed_s": res["elapsed_s"],
                "log": str(log_tmp.relative_to(repo_root)) if log_tmp.is_relative_to(repo_root) else str(log_tmp),
            }
        )

    # 2) Pecas imprimiveis (OpenSCAD -> .cache_stl -> Blender)
    for part_sel in parts:
        stl_tmp = cache_stl_dir / f"{scad_path.stem}__{part_sel}.stl"
        scad_log = cache_audit_dir / f"openscad_part__{part_sel}.log"
        bl_log = cache_audit_dir / f"blender_part__{part_sel}.log"
        bl_json = cache_audit_dir / f"metrics__{part_sel}.json"
        contact_png = None if args.no_render else (render_dir / f"{scad_path.stem}__{part_sel}_audit_2x2.png")

        scad_res = run_openscad(openscad_bin, scad_path, part_sel, stl_tmp, scad_log, args.timeout)
        if scad_res["has_fatal"] or scad_res["is_empty"] or not scad_res["stl_exists"]:
            overall_ok = False
            report["parts"].append(
                {
                    "selector": part_sel,
                    "ok": False,
                    "errors": [f"Falha ao exportar STL no OpenSCAD (empty={scad_res['is_empty']}, fatal={scad_res['has_fatal']}). Log: {scad_log}"],
                    "warnings": [],
                    "openscad_s": scad_res["elapsed_s"],
                }
            )
            continue

        metrics = run_blender_audit(
            blender_bin=blender_bin,
            blender_script=blender_script,
            stl_path=stl_tmp,
            out_json=bl_json,
            out_contact=contact_png,
            log_path=bl_log,
            max_dim=args.max_dim,
            z_tol=args.z_tol,
            overhang_deg=args.overhang_deg,
            tile_size=args.tile_size,
            samples=args.samples,
            timeout_s=args.timeout,
        )
        metrics["selector"] = part_sel
        metrics["openscad_s"] = scad_res["elapsed_s"]
        if contact_png and contact_png.exists():
            metrics["contact_sheet"] = (
                str(contact_png.relative_to(repo_root)) if contact_png.is_relative_to(repo_root) else str(contact_png)
            )
        if not metrics.get("ok", False):
            overall_ok = False
        report["parts"].append(metrics)

    report["ok"] = overall_ok
    summary_json = cache_audit_dir / "audit_summary.json"
    summary_json.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")

    # Boletim compacto em stdout (modo economico de tokens)
    verdict = "PASS_TECNICO (aguardando inspecao visual do contact sheet)" if overall_ok else "REPROVADO"
    print(f"=== AUDITORIA CAD+BLENDER: {report['scad']} ===")
    if overall_ok and not tests:
        verdict = "INCOMPLETO (nenhum teste CGAL executado; malha sem erro)"
    print(f"VEREDITO AUTOMATICO: {verdict}")

    if report["tests"]:
        print("\n[TESTES CGAL (= VAZIO)]")
        for t in report["tests"]:
            mark = "PASS" if t["ok"] else "FAIL"
            print(f"- {mark} | {t['selector']}: {t['status']} ({t['elapsed_s']}s)")

    if report["parts"]:
        print("\n[PECAS IMPRIMIVEIS]")
        for p in report["parts"]:
            mark = "PASS" if p["ok"] else "FAIL"
            if "dims_mm" not in p:
                print(f"- {mark} | {p['selector']}: {'; '.join(p.get('errors', []))}")
                continue
            d = p["dims_mm"]
            rng = p.get("mass_petg_est_range_g")
            mass_txt = f"solido {p['mass_petg_solid_g']}g (est. {rng[0]}-{rng[1]}g)" if rng else "N/A"
            print(
                f"- {mark} | {p['selector']}: {d[0]}x{d[1]}x{d[2]} mm | min_Z={p['min_z_mm']} mm "
                f"(base {p['base_contact_area_mm2']} mm2) | manifold={p['is_manifold']} | "
                f"ilhas={p['island_count']} (flut={p['floating_island_count']}) | "
                f"overhang>{p['overhang_deg_threshold']:.0f}deg={p['overhang_area_mm2']} mm2 | "
                f"PETG {mass_txt} | scad={p['openscad_s']}s bl={p['total_blender_seconds']}s"
            )
            if p.get("contact_sheet"):
                print(f"  render_2x2: {p['contact_sheet']} ({p.get('contact_sheet_layout', '')})")
            for err in p.get("errors", []):
                print(f"  ERRO: {err}")
            for warn in p.get("warnings", []):
                print(f"  AVISO: {warn}")

    rel_summary = summary_json.relative_to(repo_root) if summary_json.is_relative_to(repo_root) else summary_json
    print(f"\nLogs/JSON completos: {rel_summary}")
    return 0 if overall_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
