import requests
import csv
import re
from pathlib import Path

DATA_DIR = Path(__file__).resolve().parent.parent / "data"

# Script that pulls data from Kemeka's github repo, and makes minor adjustments to the definitions.csv file

with open(DATA_DIR / "definitions.csv", "w") as file:
    url = "https://raw.githubusercontent.com/pona-la/kemeka.pona.la/refs/heads/main/data/definitions.csv"
    response = requests.get(url)
    file.write(response.content.decode("utf-8"))
    
with open(DATA_DIR / "notes.csv", "w") as file:
    url = "https://raw.githubusercontent.com/pona-la/kemeka.pona.la/refs/heads/main/data/notes.csv"
    response = requests.get(url)
    file.write(response.content.decode("utf-8"))

with open(DATA_DIR / 'definitions.csv', newline='') as csvfile:
    reader = csv.DictReader(csvfile)
    fieldnames = reader.fieldnames
    raw_definitions = list(reader)

    definitions = []
    for row in raw_definitions:
        for key in ["times asked","submitted","keyword","pos","enumeration","tok","eng","examples"]:
            row[key] = row[key].strip()
        if row['examples'] != "":
            definitions.append(row)

    # Keep meanings in their source order when normalized keywords compare equally.
    definitions.sort(key=lambda row: re.sub(r"[^A-Za-z]", "", row["keyword"]).casefold())

    for i in range(len(definitions)):
        enumeration = definitions[i]['enumeration']
        keyword = definitions[i]['keyword']

        # if enum has a non-1 value, move on
        if enumeration != "" and enumeration != "1":
            continue
        
        previous_is_same = i > 0 and definitions[i - 1]['keyword'] == keyword
        next_is_same = i + 1 < len(definitions) and definitions[i + 1]['keyword'] == keyword

        if not previous_is_same:
            definitions[i]['enumeration'] = "1" if next_is_same else ""
        else:
            definitions[i]['enumeration'] = str(int(re.sub("[^0-9]", "", definitions[i - 1]['enumeration'])) + 1)
    
    with open(DATA_DIR / "parsed.csv", "w") as output_file:
        writer = csv.DictWriter(output_file, fieldnames=fieldnames)
        writer.writeheader()

        for row in definitions:
            writer.writerow(row)
