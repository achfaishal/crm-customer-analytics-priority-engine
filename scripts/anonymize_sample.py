import pandas as pd
from pathlib import Path

input_path = Path("data/processed/crm_analyst.csv")
output_path = Path("data/sample/sample_anonymized_crm_customer_analysis.csv")

if not input_path.exists():
    raise FileNotFoundError(
        "Put crm_analyst.csv in data/processed/ first. "
        "This file is ignored by Git and should not be uploaded to GitHub."
    )

df = pd.read_csv(input_path)
df = df.head(100).copy()

if "customer_id" in df.columns:
    df["customer_id"] = [f"CUST_{i+1:04d}" for i in range(len(df))]

if "nama_customer" in df.columns:
    df["nama_customer"] = [f"Customer {i+1}" for i in range(len(df))]

if "nomor_hp" in df.columns:
    df["nomor_hp"] = "08xxxxxxxxxx"

if "alamat" in df.columns:
    df["alamat"] = "Anonymized Address"

if "notes_crm" in df.columns:
    df["notes_crm"] = "Anonymized CRM note"

output_path.parent.mkdir(parents=True, exist_ok=True)
df.to_csv(output_path, index=False)

print(f"Anonymized sample saved to: {output_path}")
