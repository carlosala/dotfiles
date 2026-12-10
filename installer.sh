#!/bin/zsh

trap "exit" INT

function check_req {
  command -v "$@" >/dev/null 2>&1
}

case $OSTYPE in
  darwin*)
    source "${0:A:h}/install/macos.sh"
    touch "$HOME/.hushlogin"
    ;;
  linux*)
    if [[ ! -f /etc/arch-release ]]; then
      echo "Only Arch Linux and macOS are supported by this installer."
      exit 1
    fi
    source "${0:A:h}/install/arch.sh"
    ;;
  *)
    echo "Unsupported OS: $OSTYPE"
    exit 1
    ;;
esac

# install ohmyzsh
if [[ ! -d "${ZSH:-$HOME/.oh-my-zsh}" ]]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
fi

echo "Installation completed!"
echo "You may want to reboot your computer!"
