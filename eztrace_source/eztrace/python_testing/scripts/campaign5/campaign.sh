#!/bin/bash

# VARIABLES
SCRIPTS_TO_TEST=("numpy_nn" "simple_calls_many" "pytorch_nn")
TYPES=("PYTHON" "FILTERING_BATCH_PROCESS")
LOG_DIR="./../../logs"
TIMES_TRACE_DIR="$LOG_DIR/times_trace"
RECAP_TRACE_DIR="$LOG_DIR/recap_trace"
CAMPAIGN_RESULTS_DIR="$LOG_DIR/campaign_results"
DATETIME=$(date +"%Y-%m-%d_%H:%M:%S")

# CLEAN INSTALL
./../tools/script_install.sh > /dev/null 2> /dev/null
mkdir -p $TIMES_TRACE_DIR
mkdir -p $RECAP_TRACE_DIR
mkdir -p $CAMPAIGN_RESULTS_DIR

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

# END THE TESTS
unset EZTRACEPYTHON_TESTING
end_time=$(date +%s.%N)
elapsed_time=$(echo "$end_time - $start_time" | bc)
echo -e "\nCampaign done in ${elapsed_time} seconds"
echo -e "You can find you results under ${LOG_DIR} \n"

# DISPLAY RESULTS
for script_name in "${SCRIPTS_TO_TEST[@]}"; do
    output_file="${RECAP_TRACE_DIR}/${script_name}_${DATETIME}.txt"
    ./extract_results.sh $script_name $output_file | tee "${CAMPAIGN_RESULTS_DIR}/result_${script_name}.txt"
    python3 display_results.py $script_name $output_file
done

for script in "${SCRIPTS_TO_TEST[@]}"; do
    xdg-open "${CAMPAIGN_RESULTS_DIR}/c4_result_${script}.png" & > /dev/null
done

# END THE CAMPAIGN
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
echo -e "\e[1;44m  \e[1;33m ===                     STOP TEST CAMPAIGN                  === \e[0m "
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
