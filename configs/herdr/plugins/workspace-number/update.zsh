#!/usr/bin/env zsh
# 各ワークスペースに「1. dotfiles」のような番号付きの名前を$titleトークンとして報告する
#
# Herdrはトークン同士の間に「 · 」を挟むため、番号を別トークンにすると「1. · dotfiles」になる
# そのため番号とワークスペース名を1つのトークンにまとめて、組み込みのworkspaceの代わりに使用する
# 10番目以降はswitch_workspaceで移動できないため、番号を付けずに名前だけにする

emulate -L zsh
zmodload zsh/datetime

herdr=${HERDR_BIN_PATH:-herdr}
source_id=${HERDR_PLUGIN_ID:-workspace-number}

# イベントが続けて発生したときに古い内容で上書きされないよう、一覧を取得する直前の時刻 (マイクロ秒) をseqとする
# report-metadateに `--seq` を付けることで、seqが古い場合は無視される
seq=$(( epochtime[1] * 1000000 + epochtime[2] / 1000 ))

$herdr workspace list \
  | jq -r '.result.workspaces[] | [.workspace_id, .number, .label] | @tsv' \
  | while IFS=$'\t' read -r id num label; do
      if (( num <= 9 )); then
        title="$num.$label"
      else
        title=$label
      fi
      $herdr workspace report-metadata $id --source $source_id --seq $seq --token "title=$title" >/dev/null
    done
