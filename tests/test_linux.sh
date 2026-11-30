#!/usr/bin/env bash
# Pruebas del instalador de Linux y del script de espejo.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FAILED=0

pass() { printf 'PASS  %s\n' "$1"; }
fail() { printf 'FAIL  %s\n' "$1" >&2; FAILED=$((FAILED + 1)); }
check() {
  local name="$1"; shift
  if "$@" >/dev/null 2>&1; then pass "$name"; else fail "$name"; fi
}

bash -n "$ROOT/install_fps.sh" && pass 'bash -n install_fps.sh' || fail 'bash -n install_fps.sh'
bash -n "$ROOT/scripts/mirror.sh" && pass 'bash -n scripts/mirror.sh' || fail 'bash -n scripts/mirror.sh'
bash -n "$ROOT/tests/test_linux.sh" && pass 'bash -n tests/test_linux.sh' || fail 'bash -n tests/test_linux.sh'

for lang in es en ast; do
  output="$("$ROOT/install_fps.sh" --list --lang "$lang")"
  if [[ "$output" == *'cs2'* ]]; then
    pass "catálogo disponible en $lang"
  else
    fail "catálogo disponible en $lang"
  fi
done

output="$("$ROOT/install_fps.sh" --dry-run --all --yes --lang en)"
if [[ "$output" == *'DRY RUN'* ]]; then
  pass 'dry-run --all'
else
  fail 'dry-run --all'
fi

output="$("$ROOT/install_fps.sh" --dry-run --install xonotic --lang es)"
if [[ "$output" == *'apt-get install -y xonotic'* ]]; then
  pass 'dry-run de paquete nativo'
else
  fail 'dry-run de paquete nativo'
fi

output="$("$ROOT/install_fps.sh" --dry-run --install cs2 --lang en)"
if [[ "$output" == *'steam://install/730'* ]]; then
  pass 'dry-run de aplicación de Steam'
else
  fail 'dry-run de aplicación de Steam'
fi

check 'check de entorno' "$ROOT/install_fps.sh" --check --lang es
check 'versión' "$ROOT/install_fps.sh" --version

if "$ROOT/install_fps.sh" --install id_inexistente --dry-run >/dev/null 2>&1; then
  fail 'rechaza ID desconocido'
else
  pass 'rechaza ID desconocido'
fi

if "$ROOT/install_fps.sh" --lang fr --version | grep -q '1.0.0'; then
  pass 'idioma inválido usa fallback'
else
  fail 'idioma inválido usa fallback'
fi

if bash "$ROOT/scripts/mirror.sh" --help | grep -q -- '--verify'; then
  pass 'ayuda del espejo'
else
  fail 'ayuda del espejo'
fi

if bash "$ROOT/scripts/mirror.sh" --to desconocido >/dev/null 2>&1; then
  fail 'espejo rechaza destino inválido'
else
  pass 'espejo rechaza destino inválido'
fi

if (( FAILED > 0 )); then
  printf '\n%s prueba(s) fallaron\n' "$FAILED" >&2
  exit 1
fi
printf '\nTodas las pruebas de Linux pasaron\n'
