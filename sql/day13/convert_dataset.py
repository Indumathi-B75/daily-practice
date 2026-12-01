import pandas as pd

input_file = "data/raw/Online Retail.xlsx"
output_file = "data/processed/online_retail.csv"

df = pd.read_excel(input_file)

df.to_csv(output_file, index=False)

print("Dataset converted successfully!")
print("Rows:", len(df))
print("Columns:", list(df.columns))
print("CSV saved at:", output_file)
