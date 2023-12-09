#!/bin/bash

# VARIABLES
LOG_DIR="../logs"
OTF2_TRACE_DIR="$LOG_DIR/otf2_trace"
SCRIPT_NAME="numpy_nn"
PYTHON_DIR="./../python_files"

# CLEAN INSTALL
./script_install.sh > /dev/null

# COMPUTE
export EZTRACEPYTHON_TESTING="FULL"
time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py -pyf "function_filter.txt";



















# START THE CAMPAIGN
start_time=$(date +%s.%N)
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
echo -e "\e[1;44m  \e[1;33m ===                 STARTING TEST CAMPAIGN                  === \e[0m "
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "

# FUNCTION TO LAUNCH A TEST
execute_benchmark() {
    local MODE=$1
    export EZTRACEPYTHON_TESTING=$MODE
    echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    for script in "${SCRIPTS_TO_TEST[@]}"; do
        ./benchmark.sh "$script"
        echo -e "- $script measured"
    done
    echo -e "\e[1;42m\e[1;33m Done \e[0m"
}

# EXECUTE TESTS
for type in "${TYPES[@]}"; do
    execute_benchmark "$type"
done

