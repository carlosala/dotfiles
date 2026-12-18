# macOS package installation (sourced by installer.sh)
# Keep in sync with arch.sh (Linux)

if ! check_req brew; then
  echo "Homebrew is required. Install it from https://brew.sh"
  exit 1
fi

brew bundle --file="${0:A:h:h}/Brewfile"

# default node (brew), used wherever nvm is not loaded
npm install -g neovim typescript

# node, through nvm
export NVM_DIR="$HOME/.nvm"
mkdir -p "$NVM_DIR"
source "$(brew --prefix nvm)/nvm.sh"
nvm install --lts
nvm alias default 'lts/*'

# rust
"$(brew --prefix rustup)/bin/rustup" default stable
"$(brew --prefix rustup)/bin/rustup" component add rust-analyzer

# python provider for neovim
if ! python3 -c "import pynvim" >/dev/null 2>&1; then
  pip3 install --user --break-system-packages pynvim
fi
