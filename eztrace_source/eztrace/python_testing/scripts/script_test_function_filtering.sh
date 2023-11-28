#!/bin/bash

script_dir=$(realpath "$(dirname "${BASH_SOURCE[0]}")")
cd "$script_dir"

./script_install.sh

export EZTRACEPYTHON_TESTING=FILTERING_BY_FUNCTIONS

./../../install/bin/eztrace.preload -t python -o ./../logs/${EZTRACEPYTHON_TESTING}/simple_calls_many "./../python_files/simple_calls_many.py" "function_filter.txt" 0 1;