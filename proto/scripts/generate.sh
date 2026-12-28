#!/bin/sh
set -e

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT_DIR=$(CDPATH= cd -- "$SCRIPT_DIR/../.." && pwd)
PROTO_DIR="$ROOT_DIR/proto"

cd "$PROTO_DIR"
yarn pbjs -t static-module --no-beautify -w es6 --no-bundle --no-delimited --no-verify --no-comments -o ./index.js ./wa.proto
yarn pbjs -t static-module --no-beautify -w es6 --no-bundle --no-delimited --no-verify ./wa.proto | yarn pbts --no-comments -o ./index.d.ts -
node ./scripts/fix-imports.js
