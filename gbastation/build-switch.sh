#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
export WOPLAY_NATIVE_BUILD="${WOPLAY_NATIVE_BUILD:-$PWD/build/wo-sdk}"
toolchain="$DEVKITPRO/cmake/Switch.cmake"
cmake -G Ninja -S woplay-sdk/tools/cores/native -B "$WOPLAY_NATIVE_BUILD" -DWOPLAY_SIMPLE_VULKAN=ON -DWOPLAY_NX_HOST_MENU=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_TOOLCHAIN_FILE="$toolchain"
cmake --build "$WOPLAY_NATIVE_BUILD" --target woplay_tico woplay_vulkan_menu_bundle -j"${BUILD_JOBS:-8}"
cmake -G Ninja -S . -B build_tico -DCMAKE_TOOLCHAIN_FILE="$toolchain" -DPLATFORM=libnx -DLIBRETRO=ON -DUSE_TICO=ON -DNINTENDO_SWITCH=ON -DMESA_NVK_DIR="${MESA_NVK_DIR:-$PWD/../mesa-switch/builddir-unified}" -DDISABLE_LOGGING=ON -DCMAKE_BUILD_TYPE=Release
cmake --build build_tico -j"${BUILD_JOBS:-8}"
