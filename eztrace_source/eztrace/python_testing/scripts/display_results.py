# LIBRARIES
import sys
import pandas as pd
import matplotlib.pyplot as plt

# ARGUMENTS
if len(sys.argv) == 2:
    data_file = sys.argv[1]
else:
    print("Usage: display_results.py <data_file>")
    exit()

# FETCH DATA
df = pd.read_csv(data_file, sep='\s+', skiprows=2, names=['SCRIPT', 'TIME'])

# VARIABLES
title = 'Temps d\'exécution des scripts'
xlabel = 'Nom du script'
ylabel = 'Temps (s)'

# DISPLAY
plt.bar(df['SCRIPT'], df['TIME'], color='blue')
plt.grid(axis='y', linestyle='--', alpha=0.3)
plt.xlabel(xlabel)
plt.ylabel(ylabel)
plt.title(title)
plt.ylim(0, max(df['TIME']) + max(df['TIME'])/4)
plt.show()
