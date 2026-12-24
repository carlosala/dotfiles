# Arch Linux package installation (sourced by installer.sh)
# Keep in sync with ../Brewfile (macOS)

typeset -a needed_req=(
  curl
  git
  go
  nodejs-lts-krypton
  npm
  python-pip
  rustup
  yarn
  zsh
)

typeset -a shell_req=(
  bat
  dust
  eza
  fd
  fzf
  git-delta
  hyperfine
  jq
  kitty
  lazydocker-bin
  lazygit
  nawk
  python-pip
  ripgrep
  ttf-cascadia-code
  ttf-nerd-fonts-symbols
  xclip
  zathura
  zathura-pdf-mupdf
)

typeset -a nvim_req=(
  bat
  bibclean
  fd
  neovim
  ripgrep
  texlive
  tree-sitter
  tree-sitter-cli
  xclip
  xdotool
)

typeset -a opt_req=(
  perl-file-homedir
  perl-yaml-tiny
)

pacman=yay

# needed stuff
if ! check_req zsh $pacman; then
  echo "Make sure you have zsh and $pacman installed!"
  exit 1
fi

# change to zsh default shell
if [[ ! $SHELL =~ zsh$ ]]; then
  echo "Changing default shell"
  chsh -s /bin/zsh
fi

# setup yay and upgrade all packages
$pacman -Y --gendb
$pacman -Syyuu

# important stuff
$pacman -S --noconfirm --needed "${needed_req[@]}"

# shell requirements
$pacman -S --noconfirm --needed "${shell_req[@]}"

# neovim requirements
$pacman -S --noconfirm --needed "${nvim_req[@]}"

# optional dependencies, with asdeps
$pacman -S --noconfirm --needed --asdeps "${opt_req[@]}"
yarn global add typescript

# rust
rustup default stable
rustup component add rust-analyzer
