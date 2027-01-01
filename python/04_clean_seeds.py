import pandas as pd
import os

input_folder = "../data/processed"
output_folder = "../seeds"

# Create output folder if missing
os.makedirs(output_folder, exist_ok=True)

def seed_name(file):
    """Table name used in models/sources/raw_sources.yml."""
    return file.replace("_clean.csv", ".csv").replace(".csv", "_raw.csv")


def clean_csv(file):
    print(f"Cleaning: {file}")

    df = pd.read_csv(os.path.join(input_folder, file), dtype=str)

    # Remove completely empty rows
    df = df.dropna(how="all")

    # Replace problematic values
    df = df.replace(["-", ".", ""], pd.NA)

    # Strip whitespace
    df = df.map(lambda x: x.strip() if isinstance(x, str) else x)

    # Ensure all rows have correct number of columns
    df = df[df.columns]  # re-align columns

    # Save cleaned file
    df.to_csv(os.path.join(output_folder, seed_name(file)), index=False)

    print(f"Saved cleaned file -> {seed_name(file)}")


# List of your files
files = [
    "expression.csv",
    "foldchange_clean.csv",
    "annotation_clean.csv",
    "mutant_b_downregulated.csv",
    "mutant_b_upregulated.csv",
    "mutant_a_downregulated.csv",
    "mutant_a_upregulated.csv",
    "wt_downregulated.csv",
    "wt_upregulated.csv"
]

for f in files:
    clean_csv(f)

print("All files cleaned successfully.")
