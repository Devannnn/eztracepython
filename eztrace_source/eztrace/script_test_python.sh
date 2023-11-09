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
cd ..
echo -e "\n"
cp ./src/modules/python/fake_file.py ./install/bin/
./install/bin/eztrace -t python install/bin/fake_file.py 0 1
