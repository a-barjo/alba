#!/bin/sh

cd "$(dirname "$0")" &&
	go run ./src/util/neovim-to-vim/ "$@" &&
	go run ./src/build/ "$@"
