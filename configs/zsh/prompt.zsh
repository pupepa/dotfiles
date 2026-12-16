# 1行目の先頭に「╭─」を表示する
prompt_pure_precustom() {
  psvar[22]='╭─'
}

# 2行目の先頭に「╰─」を表示する。PureはPROMPTを読み込み時に1回だけ組み立てるので、組み立て後の改行の直後に差し込む
PROMPT=${PROMPT//'${prompt_newline}'/'${prompt_newline}%F{$prompt_pure_colors[custom:prefix]}╰─ %f'}

# 未コミットの変更を、未ステージ (*)、ステージ済み (+)、未追跡 (?) に分けて表示する
zstyle :prompt:pure:git:dirty detailed yes
