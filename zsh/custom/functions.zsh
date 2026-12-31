function $ {
  "$@" # useful when c&p commands
}

function gccom {
  if (( $# )); then
    for file in $@; do
      if [[ ${file:e} == "c" ]] && [[ -f $file ]]; then
        gcc -o ${file:r} -g -Wall $file -lm
        (( ! $? )) && echo "$file compiled!"
      else
        echo "$file is not a C file!"
      fi
    done
  else
    for file in $(fd -t f -d 2 -e c -HI); do
      gcc -o ${file:r} -g -Wall $file -lm
      (( ! $? )) && echo "$file compiled!"
    done
  fi
  unset file
}

function icat {
  kitten icat $@
}

function openNvim {
  if (( $# )); then
    nvim -O $@
  else
    nvim .
  fi
}

typeset -ga _torrentrackers_lists=(
  'best:Recommended trackers (default)'
  'all:All public trackers'
  'best_ip:Recommended trackers by IP address'
  'all_https:HTTPS-only trackers'
)

function torrentrackers {
  local list=${1-best} trackers
  local url=https://raw.githubusercontent.com/ngosang/trackerslist/master
  local -a lists=(${_torrentrackers_lists%%:*})
  if (( $# > 1 || ! ${lists[(Ie)$list]} )); then
    print -u2 "Usage: torrentrackers [${(j:|:)lists}]"
    return 2
  fi

  trackers=$(curl -fsSL --max-time 10 "$url/trackers_${list}.txt") || return 1
  if [[ -z $trackers ]]; then
    print -u2 "Empty tracker list: $list"
    return 1
  fi
  print -r -- "$trackers" | clipcopy
}

function _torrentrackers {
  (( CURRENT == 2 )) || return 1
  _describe 'tracker list' _torrentrackers_lists
}
compdef _torrentrackers torrentrackers
