#!/bin/sh

cd "$(dirname "$0")" &&
	go run ./src/build/ "$@"
