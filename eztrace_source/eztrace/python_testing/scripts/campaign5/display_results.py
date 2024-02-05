# MODULES
import os
import sys
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

# ARGUMENTS
if len(sys.argv) == 3:
    script_name = sys.argv[1]
    data_file = sys.argv[2]
else:
    print("Usage: display_results.py <data_file> <script_name>")
    exit()

# VÉRIFICATION DE L'EXISTENCE DU FICHIER
if not os.path.exists(data_file):
    print(
        f"[ERROR] In {sys.argv[0]}, the following file does not exist : {data_file}")
    exit()

# VARIABLES
CAMPAIGN_RESULTS = "../../results/campaign5"
TITLE = f'[CAMPAIGN 5] Temps d\'exécution du script {script_name}'
xlabel = 'Nom du script'
ylabel = 'Temps (s)'

# READ DATA
df = pd.read_csv(data_file, sep='\s+', skiprows=2,
                 names=["SCRIPT", "PYTHON", "PYTHON_TRACER", "PYTHON_TRACER_FILTERED", "C_TRACER", "C_TRACER_FILTERED"])
dfs = pd.melt(df, id_vars="SCRIPT")
dfs = dfs.rename(columns={"variable": "type"})

# DISPLAY DATA
plt.figure(figsize=(12, 6))
custom_palette = {'PYTHON': '#1976D2', 'PYTHON_TRACER': '#D32F2F',
                  'PYTHON_TRACER_FILTERED': '#7B1FA2', 'C_TRACER': '#388E3C', 'C_TRACER_FILTERED': '#FFA000'}
ax = sns.barplot(x='SCRIPT', y='value', hue='type',
                 data=dfs, palette=custom_palette)

for p in ax.patches:
    if p.get_height() > 0.01:
        ax.annotate(f'{p.get_height():.2f}s', (p.get_x() + p.get_width() / 2., p.get_height()),
                    ha='center', va='center', xytext=(0, 10), textcoords='offset points', fontsize=8)

ax.legend(loc='upper right')
plt.ylim(0, max(df['PYTHON_TRACER']) + max(df['PYTHON_TRACER'])/4)
plt.xlabel(xlabel)
plt.ylabel(ylabel)
plt.title(TITLE, fontsize=16, fontweight='bold')
plt.grid(axis='y', linestyle='--', alpha=0.3)

# SAVE
output_file = f'{CAMPAIGN_RESULTS}/c5_result_{script_name}.png'
plt.savefig(output_file)
