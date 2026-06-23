import pandas as pd
import glob

csv_files = glob.glob("data/raw/*.csv")

for file in csv_files:
    df = pd.read_csv(file)
    print(f"\nFile: {file}")
    print("Shape:", df.shape)
    print("Dtypes:\n", df.dtypes)
    print("Head:\n", df.head())
    if df.isnull().sum().sum() > 0:
        print("⚠️ Missing values detected")
    if df.duplicated().any():
        print("⚠️ Duplicate rows detected")
