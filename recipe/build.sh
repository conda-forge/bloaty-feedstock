#!/bin/bash

set -euxo pipefail

cmake -S . -B build -GNinja $CMAKE_ARGS \
  -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_TESTING=OFF
cmake --build build --target install
