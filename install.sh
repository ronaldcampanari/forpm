#!/bin/sh
# Instala (ou atualiza) o ForPM no macOS a partir da versão mais recente em
# https://github.com/ronaldcampanari/forpm/releases/latest
#
#   curl -fsSL https://raw.githubusercontent.com/ronaldcampanari/forpm/main/install.sh | sh
#
# Baixa o .dmg, confere o SHA-256 com o SHA256SUMS.txt da mesma versão e copia o
# ForPM.app para /Applications (ou para FORPM_INSTALL_DIR, se definida). Não pede
# senha de administrador e não envia nenhum dado: só baixa do GitHub.

set -eu

REPO="ronaldcampanari/forpm"
BASE="https://github.com/$REPO/releases/latest/download"

fail() {
  printf '\n\033[31mErro:\033[0m %s\n' "$1" >&2
  exit 1
}

main() {
  [ "$(uname -s)" = "Darwin" ] || fail "este script é para macOS. No Windows, veja https://github.com/$REPO#windows-10-ou-11"

  dest="${FORPM_INSTALL_DIR:-/Applications}"
  mkdir -p "$dest" 2>/dev/null || true
  [ -w "$dest" ] || fail "sem permissão para gravar em $dest. Rode de novo com: FORPM_INSTALL_DIR=\"\$HOME/Applications\" sh"

  if pgrep -xq ForPM; then
    fail "o ForPM está aberto. Feche-o (⌘Q) e rode o comando de novo."
  fi

  tmp="$(mktemp -d)"
  mnt="$tmp/volume"
  # Limpa e preserva o código de saída (sem o "exit $st", uma falha sairia com 0).
  trap 'st=$?; hdiutil detach -quiet "$mnt" 2>/dev/null || true; rm -rf "$tmp"; exit $st' EXIT
  trap 'exit 130' INT TERM

  echo "→ Procurando a versão mais recente…"
  curl -fsSL "$BASE/SHA256SUMS.txt" -o "$tmp/SHA256SUMS.txt" || fail "não consegui baixar o SHA256SUMS.txt. Confira a internet."
  line="$(grep '_universal\.dmg$' "$tmp/SHA256SUMS.txt" | head -n 1)"
  [ -n "$line" ] || fail "não achei o instalador do macOS na versão mais recente."
  expected="$(printf '%s' "$line" | awk '{print $1}')"
  file="$(printf '%s' "$line" | awk '{print $2}')"
  version="$(printf '%s' "$file" | sed -e 's/^ForPM_//' -e 's/_universal\.dmg$//')"

  echo "→ Baixando ${file}…"
  curl -fL --progress-bar "$BASE/$file" -o "$tmp/$file" || fail "o download do $file falhou."

  echo "→ Conferindo o SHA-256…"
  actual="$(shasum -a 256 "$tmp/$file" | awk '{print $1}')"
  [ "$actual" = "$expected" ] || fail "o SHA-256 não confere (esperado $expected, veio $actual). Nada foi instalado."

  echo "→ Instalando em ${dest}…"
  mkdir -p "$mnt"
  hdiutil attach -quiet -nobrowse -readonly -mountpoint "$mnt" "$tmp/$file" || fail "não consegui abrir o $file."
  [ -d "$mnt/ForPM.app" ] || fail "o ForPM.app não está dentro do $file."
  rm -rf "$dest/ForPM.app"
  ditto "$mnt/ForPM.app" "$dest/ForPM.app"

  printf '\n\033[32m✓ ForPM %s instalado em %s/ForPM.app\033[0m\n' "$version" "$dest"
  echo "  Abra pelo Launchpad ou com: open \"$dest/ForPM.app\""
}

main "$@"
