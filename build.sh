#!/bin/sh

cmake -G $1 -DCMAKE_BUILD_TYPE=$2 -DACTIVE_LIB=$3 -DLIB_TYPE=$4 -S .. -B "./build/${2:-}"

cmake --build "./build/${2:-}"
