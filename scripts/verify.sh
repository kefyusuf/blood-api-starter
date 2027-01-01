#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
docker build --platform linux/amd64 -t blood-api-starter-toolchain:0.0.28 "$root"
docker run --pull never --rm --network none --cap-drop ALL --security-opt no-new-privileges \
  --memory 4g --cpus 2 blood-api-starter-toolchain:0.0.28 sh /usr/local/bin/verify-blood
