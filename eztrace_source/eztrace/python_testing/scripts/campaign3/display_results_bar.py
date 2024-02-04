# MODULES
import os
import sys
import pandas as pd
import matplotlib.pyplot as plt

# ARGUMENTS
if len(sys.argv) == 3:
    script_name = sys.argv[1]
    data_file = sys.argv[2]
else:
    print("Usage: display_results.py <data_file> <script_name>")
    exit()

# VARIABLES
CAMPAIGN_RESULTS="../../results/campaign3"
TITLE = f'[CAMPAIGN 3] Repartition of the execution time of the script {script_name}'
COLORS = ['#1976D2', '#D32F2F', '#388E3C', '#7B1FA2', '#FFA000']

# VÉRIFICATION DE L'EXISTENCE DU FICHIER
if not os.path.exists(data_file):
    print(f"[ERROR] In {sys.argv[0]}, the following file does not exist : {data_file}")
    exit()

# DISPLAY DATA
dataframe = pd.read_csv(data_file, sep='\s+', skiprows=1, names=['PART', 'OVERHEAD'])
plt.figure(figsize=(10, 8)) 
bottom = 0
for i in range(len(dataframe['OVERHEAD'])):
    plt.bar(0, dataframe['OVERHEAD'][i], bottom=bottom, color=COLORS[i], label=dataframe['PART'][i])
    bottom += dataframe['OVERHEAD'][i]

# DISPLAY META INFORMATION
plt.title(TITLE, fontsize=16, fontweight='bold')
plt.legend(dataframe['PART'] + ': ' + dataframe['OVERHEAD'].astype(str), title="Duration (in seconds)", loc='lower right', bbox_to_anchor=(0.36, -0.15))

# SAVE
output_file = f'{CAMPAIGN_RESULTS}/c3_result_bar_{script_name}.png'
plt.savefig(output_file)
