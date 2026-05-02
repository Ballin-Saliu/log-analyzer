import matplotlib.pyplot as plt
from collections import Counter
import re

ips = []

with open("../logs/sample.log") as f:
    for line in f:
        if "Failed password" in line:
            match = re.search(r'\d+\.\d+\.\d+\.\d+', line)
            if match:
                ips.append(match.group())

counts = Counter(ips)

plt.bar(counts.keys(), counts.values())
plt.xticks(rotation=45)
plt.title("Failed Login Attempts by IP")
plt.show()
