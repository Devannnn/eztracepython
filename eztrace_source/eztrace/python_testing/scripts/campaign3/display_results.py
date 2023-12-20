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
CAMPAIGN_RESULTS="../../logs/campaign_results"
TITLE = f'Repartition of the execution time of the script {script_name}'

# VÉRIFICATION DE L'EXISTENCE DU FICHIER
if not os.path.exists(data_file):
    print(f"[ERROR] In {sys.argv[0]}, the following file does not exist : {data_file}")
    exit()

# DISPLAY DATA
dataframe = pd.read_csv(data_file, sep='\s+', skiprows=1, names=['PART', 'OVERHEAD'])
plt.figure(figsize=(8, 8)) 
plt.pie(dataframe['OVERHEAD'], labels=dataframe['PART'], autopct='%1.1f%%', startangle=140)
plt.suptitle(TITLE, y=0.05, va='bottom')
plt.legend(dataframe['PART'] + ': ' + dataframe['OVERHEAD'].astype(str), title="Duration (in seconds)", loc='lower right', bbox_to_anchor=(0.45, 0.89))

# SAVE
output_file = f'{CAMPAIGN_RESULTS}/result_{script_name}.png'
plt.savefig(output_file)
