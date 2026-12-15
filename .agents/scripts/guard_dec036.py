#!/usr/bin/env python3
"""PreToolUse hook: trava DEC-036 para proteger Para impressao/ e SCAD/.

Exige confirmacao explicita do usuario ("force_ask") antes de qualquer
escrita, movimentacao, remocao ou exportacao em `Para impressao/` ou `SCAD/`.
Portatil entre Windows 11 (cmd /c) e Linux (sh -c).
"""

from __future__ import annotations

import json
import re
import sys

PROTECTED_PATH_RE = re.compile(r"(^|/)(para impressao|scad)(/|$)", re.IGNORECASE)

MUTATING_CMD_PATTERNS = [
    # Redirecionamento para pastas protegidas (ignora setas '->' e '=>')
    re.compile(r"(?<![-=])>{1,2}\s*[\"']?[^|;&]*(para impressao|scad[/\\])", re.IGNORECASE),
    # Exportacao direta via openscad -o / --output
    re.compile(r"\bopenscad\b[^|;&]*(-o|--output)\s*[\"']?[^|;&]*(para impressao|scad[/\\])", re.IGNORECASE),
    # Comandos de copia, movimentacao, remocao ou escrita (POSIX, Git e PowerShell/CMD)
    re.compile(
        r"\b(cp|mv|rm|tee|install|touch|copy|xcopy|robocopy|move|del|erase|"
        r"copy-item|move-item|remove-item|set-content|add-content|out-file|"
        r"git\s+(mv|rm))\b[^|;&]*(para impressao|scad[/\\])",
        re.IGNORECASE,
    ),
]

GIT_COMMIT_MSG_RE = re.compile(r"(\bgit\s+commit\b[^|;&]*?-m\s*)(\"[^\"]*\"|'[^']*')", re.IGNORECASE)

FILE_TOOLS = {
    "write_to_file",
    "replace_file_content",
    "multi_replace_file_content",
    "write_file",
    "edit_file",
}


def _norm(path: str) -> str:
    return path.replace("\\", "/").strip()


def _is_protected_path(path: str) -> bool:
    norm = _norm(path)
    if not norm:
        return False
    # Nao bloquear nada dentro de revisao/
    if "/revisao/" in f"/{norm.lower()}/":
        return False
    return bool(PROTECTED_PATH_RE.search(norm))


def _check_payload(payload: dict) -> dict:
    tool_call = payload.get("toolCall") or {}
    tool_name = str(tool_call.get("name") or "").lower()
    args = tool_call.get("args") or {}

    if tool_name in FILE_TOOLS:
        for key in ("TargetFile", "Path", "path", "file_path"):
            val = args.get(key)
            if isinstance(val, str) and _is_protected_path(val):
                return {
                    "decision": "force_ask",
                    "reason": (
                        "DEC-036: escrita direta em 'Para impressao/' ou 'SCAD/' "
                        "exige aprovacao explicita do Allan."
                    ),
                }
        return {"decision": "allow"}

    if tool_name == "run_command":
        cmd = str(args.get("CommandLine") or args.get("command") or "")
        cmd_clean = GIT_COMMIT_MSG_RE.sub(r"\1''", cmd)
        for pat in MUTATING_CMD_PATTERNS:
            if pat.search(cmd_clean):
                return {
                    "decision": "force_ask",
                    "reason": (
                        "DEC-036: comando com escrita/exportacao em 'Para impressao/' "
                        "ou 'SCAD/' exige aprovacao explicita do Allan."
                    ),
                }
        return {"decision": "allow"}

    return {"decision": "allow"}


def main() -> int:
    try:
        raw = sys.stdin.read()
        payload = json.loads(raw) if raw.strip() else {}
        result = _check_payload(payload)
    except Exception:
        # Fail-open seguro para nunca travar o loop do agente
        result = {"decision": "allow"}

    sys.stdout.write(json.dumps(result, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
