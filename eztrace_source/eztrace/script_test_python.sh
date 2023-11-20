#!/bin/bash

# Cleaning up last install/test/results
echo "Cleanup :"
if [ -d "./build" ]; then
  echo "Deleting ./build/"
  rm -r "./build"
fi

if [ -d "./install" ]; then
  echo "Deleting ./install/"
  rm -r "./install"
fi

rm -r "./python_testing/logs/*"
echo "cleanup done..."

# Building and Installing eztrace with python module
echo "Installing..."
mkdir build install
cd build
cmake .. -DCMAKE_INSTALL_PREFIX=$PWD/../install -DEZTRACE_ENABLE_PYTHON=ON
make install

# Running eztrace_preload with python test file
cd ..
echo -e "\n"
./install/bin/eztrace.preload -t python -o python_testing/logs ./python_testing/fake_file.py 0 1

# Printing restults
if [ -n "./python_testing/logs/eztrace_log.otf2" ]; then
    otf2-print "python_testing/logs/eztrace_log.otf2"
    vite "python_testing/logs/eztrace_log.otf2"
fi