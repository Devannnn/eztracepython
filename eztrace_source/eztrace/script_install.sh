#!/bin/bash

echo "Cleanup :"
if [ -d "./build" ]; then
  echo "Deleting ./build/"
  rm -r "./build"
fi

if [ -d "./install" ]; then
  echo "Deleting ./install/"
  rm -r "./install"
fi

echo "cleanup done..."
echo "Installing..."
mkdir build install
cd build
cmake .. -DCMAKE_INSTALL_PREFIX=$PWD/../install -DEZTRACE_ENABLE_PYTHON=ON
make install
echo -e "\n"
./../install/bin/eztrace_avail
