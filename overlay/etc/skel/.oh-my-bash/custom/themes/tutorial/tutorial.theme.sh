#! bash oh-my-bash.module
# Tema "tutorial": azul -> fúcsia com degradê no usuário@host

# ── Ajustes ───────────────────────────────────────────────
TUT_COR_INICIO="#4FA3FF"   # azul
TUT_COR_FIM="#F25CD8"      # fúcsia (um pouco clareado p/ legibilidade)
TUT_GRADIENTE_DIR=0        # 1 = degradê também no diretório

# ── Utilitários ───────────────────────────────────────────
_tut_rgb() { local h=${1#\#}; printf '%d %d %d' 0x${h:0:2} 0x${h:2:2} 0x${h:4:2}; }

_tut_cor() {  # _tut_cor R G B -> sequência truecolor com marcadores de "largura zero"
  printf '\001\e[38;2;%d;%d;%dm\002' "$1" "$2" "$3"
}

_tut_hex() { local r g b; read -r r g b <<< "$(_tut_rgb "$1")"; _tut_cor "$r" "$g" "$b"; }

_tut_grad() {  # _tut_grad "texto" "#inicio" "#fim" -> texto com degradê
  local txt=$1 r1 g1 b1 r2 g2 b2 out="" i n
  read -r r1 g1 b1 <<< "$(_tut_rgb "$2")"
  read -r r2 g2 b2 <<< "$(_tut_rgb "$3")"
  n=${#txt}
  for (( i = 0; i < n; i++ )); do
    if (( n > 1 )); then
      out+=$(_tut_cor $(( r1 + (r2 - r1) * i / (n - 1) )) \
                      $(( g1 + (g2 - g1) * i / (n - 1) )) \
                      $(( b1 + (b2 - b1) * i / (n - 1) )))
    else
      out+=$(_tut_cor "$r1" "$g1" "$b1")
    fi
    out+=${txt:i:1}
  done
  printf '%s' "$out"
}

_tut_dir_cor=$(_tut_hex "#D6DCF5")   # branco-lavanda (diretório)
_tut_git_cor=$(_tut_hex "#7FE3FF")   # ciano claro (branch)
_tut_seta_cor=$(_tut_hex "$TUT_COR_FIM")
_tut_erro_cor=$(_tut_hex "#FF5370")
_tut_moldura=$(_tut_hex "#5A5F8C")   # azul-acinzentado
_tut_bold=$'\001\e[1m\002'
_tut_reset=$'\001\e[0m\002'

# usuário@host não muda: o degradê é calculado uma vez só
_tut_userhost=$(_tut_grad "${USER}@${HOSTNAME%%.*}" "$TUT_COR_INICIO" "$TUT_COR_FIM")

function _omb_theme_PROMPT_COMMAND() {
  local status=$?
  _tut_seta=$_tut_seta_cor
  (( status != 0 )) && _tut_seta=$_tut_erro_cor

  local dir=${PWD/#$HOME/\~}
  if (( TUT_GRADIENTE_DIR )); then
    _tut_dir=$(_tut_grad "$dir" "$TUT_COR_INICIO" "$TUT_COR_FIM")
  else
    _tut_dir="${_tut_dir_cor}${dir}"
  fi

  local branch
  branch=$(git branch --show-current 2>/dev/null)
  _tut_git=""
  [[ -n $branch ]] && _tut_git=" ${_tut_moldura}on ${_tut_git_cor} ${branch}"

  # textos variáveis entram por referência ('${...}'), assim nomes de pasta
  # com $, ` ou \ aparecem certinhos e nunca são executados
  PS1='\n${_tut_moldura}╭─ ${_tut_bold}${_tut_userhost}${_tut_reset} ${_tut_moldura}in ${_tut_dir}${_tut_git}${_tut_reset}\n${_tut_moldura}╰─${_tut_bold}${_tut_seta}❯${_tut_reset} '
}

_omb_util_add_prompt_command _omb_theme_PROMPT_COMMAND
