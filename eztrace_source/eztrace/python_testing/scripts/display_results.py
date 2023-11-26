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
ylabel = 'Temps (s)'

# FETCH DATA
df = pd.read_csv(data_file, sep='\s+', skiprows=2, names=['SCRIPT', 'TIME', 'DIFF'])
df_diff = df[['SCRIPT', 'DIFF']]
fig, ax = plt.subplots()
df_diff.set_index('SCRIPT').T.plot(kind='bar', stacked=True, ax=ax)

# DISPLAY
plt.grid(axis='y', linestyle='--', alpha=0.3)
plt.ylabel(ylabel)
plt.title(title)
handles, labels = ax.get_legend_handles_labels()
ax.legend(handles[::-1], labels[::-1], title='Légende', loc='upper right')
plt.show()
