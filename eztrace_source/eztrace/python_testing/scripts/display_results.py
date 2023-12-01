# LIBRAIRIES
import sys
import pandas as pd
import matplotlib.pyplot as plt

# ARGUMENTS
if len(sys.argv) == 2:
    data_file = sys.argv[1]
else:
    print("Usage: display_results.py <data_file>")
    exit()

# VARIABLES
title = 'Répartition du temps d\'exécution du programme'
xlabel = 'Nom du script'
ylabel = 'Temps (s)'

# FETCH DATA
df = pd.read_csv(data_file, sep='\s+', skiprows=1, names=['SCRIPT', 'TIME', 'DIFF'])
df_diff = df[['SCRIPT', 'DIFF']]

# DISPLAY
colors = ['red', 'green', 'blue', 'orange', 'purple']
for i in range(len(df['SCRIPT'])):
    plt.bar(df['SCRIPT'][i], df['TIME'][i], color=colors[i])
plt.grid(axis='y', linestyle='--', alpha=0.3)
plt.xlabel(xlabel)
plt.ylabel(ylabel)
plt.title(title)
plt.ylim(0, max(df['TIME']) + max(df['TIME'])/4)
plt.show()

