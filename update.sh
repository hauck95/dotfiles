#!/usr/bin/env bash

#this script is for updating the folders with what i have
#locally

rsync -av --exclude='.git' ~/.config/nvim .
rsync -av --exclude='.git' ~/.config/kitty .
rsync -av --exclude='.git' ~/.config/fish .
rsync -av --exclude='.git' ~/.config/niri .
rsync -av --exclude='.git' ~/.config/noctalia .

cp ~/.bashrc .
cp ~/.gitconfig .

echo "Dotfiles updated!"
