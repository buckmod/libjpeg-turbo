#!/usr/bin/env bash
set -euo pipefail
src=$(realpath "$1")
out=$(realpath "$2")
CC=$(realpath -s "$(command -v "$3")")
AR=$(realpath -s "$(command -v "$4")")
export CC AR
shift 4
export CFLAGS="$* -fPIC"
cd "$BUCK_SCRATCH_PATH"
cmake -G Ninja -S "$src" -B . -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_FLAGS_RELEASE=-DNDEBUG -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
    -DCMAKE_AR="$AR" -DWITH_TESTS=OFF -DWITH_TOOLS=OFF -DREQUIRE_SIMD=ON
cmake --build . --parallel 6
mkdir -p "$out"/{include,lib,internal}
cp "$src"/src/{jerror,jmorecfg,jpeglib,turbojpeg}.h jconfig.h "$out/include/"
cp jconfigint.h "$out/internal/"
cp -L libjpeg.a libturbojpeg.a libturbojpeg.so.0 libjpeg.so.62 "$out/lib/"
