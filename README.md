<h2 align="center">✨ CARLO'S DOTFILES ✨</h2>

### Requirements

- git
- zsh installed and set up
  1. Install zsh (e.g. `apt install zsh`)
  2. If setting up your shell manually, use zsh as your default shell (`chsh -s "$(command -v zsh)"`)
  3. Install [ohmyzsh](https://ohmyz.sh)
- python3 & pip3
- [neovim](https://neovim.io) (`>=0.12`)
- npm / yarn
- cargo
  - To install it, use [rustup](https://rustup.rs)

_As you could have imagined, this are requirements only for `zsh` and `nvim`_

### Usage

1. Clone the repo and submodules:

```sh
git clone git@github.com:carlosala/dotfiles.git
cd dotfiles
git submodule update --init
```

2. The `installer.sh` installs the needed packages and detects your OS. To run it:

```sh
./installer.sh
```

- **Arch Linux**: packages are installed with `yay` (see `install/arch.sh`).
- **macOS**: packages are installed with [Homebrew](https://brew.sh) (see `Brewfile` and `install/macos.sh`). The installer
  registers Homebrew's Zsh in `/etc/shells` and sets it as your login shell. You may be prompted for your password.
  Open a new terminal window to use it. Node is installed through `nvm`, and Rust through `rustup`.
  LaTeX and PDF tooling are not installed. To sign commits, import
  your GPG key afterwards (`gpg --import`).

In any other system, install the packages declared in those files to make everything work seamlessly.

3. Copy the config you want to your config directory. These are the standard paths:
   - nvim: `~/.config/nvim`
   - zsh: `~/.zshrc` & `~/.oh-my-zsh/custom`
4. You are ready to go!

### Other tools

As you can see, there are many other configuration files. I don't plan to document the requirements for them any time
soon. Even though, feel free to try them!

Thanks for giving my dotfiles a try!
