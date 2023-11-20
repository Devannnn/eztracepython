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
find . -type d -name '*_trace' -exec rm -r {} +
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
./install/bin/eztrace.preload -t python fake_file.py 0 1

# Printing restults
trace_folder=$(find . -type d -name '*_trace' -print -quit)
if [ -n "$trace_folder" ]; then
    # Your additional logic using $trace_folder
    otf2-print "${trace_folder}/eztrace_log.otf2"
    vite "${trace_folder}/eztrace_log.otf2"
fi