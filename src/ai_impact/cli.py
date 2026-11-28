import json
from pathlib import Path

import pandas as pd
import typer
from rich import print

app = typer.Typer(help="AI Usage & Impact Intelligence Platform CLI")


@app.command()
def audit(
    input: Path = typer.Option(..., exists=True, readable=True, help="CSV source file"),
    output: Path = typer.Option(Path("reports/dataset_audit.json"), help="JSON report path"),
):
    """Profile a CSV dataset without modifying the source file."""
    df = pd.read_csv(input, low_memory=False)
    report = {
        "file_name": input.name,
        "file_size_bytes": input.stat().st_size,
        "row_count": int(len(df)),
        "column_count": int(len(df.columns)),
        "columns": [
            {
                "name": str(col),
                "inferred_dtype": str(df[col].dtype),
                "null_count": int(df[col].isna().sum()),
                "null_pct": round(float(df[col].isna().mean() * 100), 2),
                "distinct_count": int(df[col].nunique(dropna=True)),
                "sample_values": [str(v) for v in df[col].dropna().head(5).tolist()],
            }
            for col in df.columns
        ],
        "duplicate_rows": int(df.duplicated().sum()),
        "duplicate_column_names": bool(df.columns.duplicated().any()),
        "source_note": "Dataset reported as synthetic on its Kaggle page; verify metadata.",
    }
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"[green]Audit completed:[/green] {output}")
    print(f"Rows: {len(df)} | Columns: {len(df.columns)} | Duplicate rows: {report['duplicate_rows']}")


if __name__ == "__main__":
    app()
