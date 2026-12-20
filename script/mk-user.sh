#!/usr/bin/env bash

USERNAME=$1
[[ -z $USERNAME ]] && { echo "! No hostname set"; exit 1; }

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
USER_DIR=$( realpath "$SCRIPT_DIR/../user" )

mkdir "$USER_DIR/$USERNAME"
touch "$USER_DIR/$USERNAME/default.nix"
touch "$USER_DIR/$USERNAME/enabled.nix"
touch "$USER_DIR/$USERNAME/home.nix"
mkdir "$USER_DIR/$USERNAME/config"
