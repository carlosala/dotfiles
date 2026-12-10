#!/bin/zsh
DIR=${0:h}

mkdir -p ~/.config

cp -r $DIR/bat ~/.config
cp -r $DIR/git ~/.config
cp -r $DIR/kitty ~/.config
cp -r $DIR/lazydocker ~/.config
cp -r $DIR/lazygit ~/.config
cp -r $DIR/nvim ~/.config
cp -r $DIR/vale/vale.ini ~/.vale.ini
cp $DIR/zsh/zshenv ~/.zshenv
cp $DIR/zsh/zshrc ~/.zshrc
cp -r $DIR/zsh/custom $ZSH

# not needed on macOS
if [[ $OSTYPE != darwin* ]]; then
  cp -r $DIR/alacritty ~/.config
  cp $DIR/latexindent/indentconfig.yaml ~/.indentconfig.yaml
  cp $DIR/latexindent/latexindent.yaml ~/.latexindent.yaml
  cp -r $DIR/latexmk ~/.config
  cp -r $DIR/yay ~/.config
  cp -r $DIR/zathura ~/.config
fi

echo 'Done!'
