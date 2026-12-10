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
