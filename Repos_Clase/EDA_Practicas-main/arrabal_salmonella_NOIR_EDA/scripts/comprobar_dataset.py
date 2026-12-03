"""Comprobaciones sencillas sin librerías de test."""
from pathlib import Path
import pandas as pd
ruta = Path(__file__).resolve().parents[1] / "datos" / "S_typh_original.csv"
df = pd.read_csv(ruta)
assert df.shape == (136,15), f"Dimensiones inesperadas: {df.shape}"
assert df["id"].nunique() == 136
assert df["set"].nunique() == 47
assert int(df["case"].sum()) == 47
assert int(df["age"].isna().sum()) == 19
assert int(df["plant7"].isna().sum()) == 13
print("OK: dataset real S.typh, 136 filas, 15 columnas, 47 casos y ausencias esperadas.")
