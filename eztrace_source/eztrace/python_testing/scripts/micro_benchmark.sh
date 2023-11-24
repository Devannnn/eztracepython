#!/bin/bash

# We consider that eztracepython is already installed
# If not, use script install.sh located at root folder

./../../install/bin/eztrace.preload -t python -o ./../logs/simple_calls ./../python_files/simple_calls.py 0 1
