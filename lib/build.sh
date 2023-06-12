#!/usr/bin/env bash

# Bash strict mode http://redsymbol.net/articles/unofficial-bash-strict-mode/
set -euo pipefail
IFS=$'\n\t'

if [[ -z ${N64_INST-} ]]; then
  echo N64_INST environment variable is not defined
  echo Please set N64_INST to point to your libdragon toolchain directory
  exit 1
fi

echo Building libmad.
pushd libmad
CC="$N64_INST/bin/mips64-elf-gcc" \
LD="$N64_INST/bin/mips64-elf-ld" \
CFLAGS="-std=c99 -march=vr4300 -mtune=vr4300 -I$N64_INST/mips64-elf/include" \
LDFLAGS="-L$N64_INST/lib -Tn64.ld" \
LIBS="-ldragon -lc -ldragonsys" \
./configure --host=mips64-elf --prefix="$N64_INST"
make
make install
popd
echo Finished building libmad.

echo Building libyaml.
pushd libyaml
# Fix line endings for linux (devcontainer).
find . -type f -exec sed -i 's/\r$//' {} \;

./bootstrap
export PATH=$PATH:$N64_INST/bin
CFLAGS="-std=gnu99 -march=vr4300 -mtune=vr4300" \
LDFLAGS="-L$N64_INST/lib -Tn64.ld" \
LIBS="-ldragon -lc -ldragonsys -lnosys" \
./configure --host=mips64-elf --prefix=$N64_INST
make
make install

popd
echo Finished building libyaml.
