#!/bin/bash

# Going to root
cd ./../..

# Cleaning up last install/test/results
./cleanup.sh

# Building and Installing eztrace with python module
echo "Installing..."
mkdir build install
cd build
cmake .. -DCMAKE_INSTALL_PREFIX=$PWD/../install -DEZTRACE_ENABLE_PYTHON=ON
make install

# Running eztrace_preload with python test file
unset EZTRACEPYTHON_TESTING
cd ..
echo -e "\n"
./install/bin/eztrace.preload -t python -o python_testing/logs ./python_testing/python_files/pytorch_nn.py

# Printing restults
if [ -n "./python_testing/logs/eztrace_log.otf2" ]; then
    otf2-print "python_testing/logs/eztrace_log.otf2"
    otf2-print "python_testing/logs/eztrace_log.otf2" > ./python_testing/logs/otf2_trace.txt
    vite "python_testing/logs/eztrace_log.otf2"
fi