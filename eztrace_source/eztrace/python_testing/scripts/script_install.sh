#!/bin/bash

./cleanup.sh

echo "Installing..."
cd ./../../
mkdir build install
cd build
cmake .. -DCMAKE_INSTALL_PREFIX=$PWD/../install -DEZTRACE_ENABLE_PYTHON=ON
make install
echo -e "\n"
./../install/bin/eztrace_avail