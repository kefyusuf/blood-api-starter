$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
docker build --platform linux/amd64 -t blood-api-starter-toolchain:0.0.28 $root
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
docker run --pull never --rm --network none --cap-drop ALL --security-opt no-new-privileges --memory 4g --cpus 2 blood-api-starter-toolchain:0.0.28 sh /usr/local/bin/verify-blood
exit $LASTEXITCODE
