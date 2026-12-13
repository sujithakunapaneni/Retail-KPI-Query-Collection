"""Run the Retail KPI Query Collection using Python's built-in sqlite3 module."""
from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parent
DB_PATH = ROOT / "retail_kpi.db"

def print_rows(cursor):
    rows = cursor.fetchall()
    headers = [column[0] for column in cursor.description]
    if not rows:
        print("(No rows)")
        return
    widths = [max(len(str(headers[i])), *(len(str(row[i])) for row in rows))
              for i in range(len(headers))]
    print(" | ".join(str(headers[i]).ljust(widths[i]) for i in range(len(headers))))
    print("-+-".join("-" * width for width in widths))
    for row in rows:
        print(" | ".join(str(row[i]).ljust(widths[i]) for i in range(len(headers))))

def main():
    connection = sqlite3.connect(DB_PATH)
    try:
        connection.executescript((ROOT / "schema.sql").read_text(encoding="utf-8"))
        print(f"Database created and sample data loaded: {DB_PATH.name}")

        sql_text = (ROOT / "queries.sql").read_text(encoding="utf-8")
        # Execute each SQL statement separately so each report can be labelled.
        statements = [part.strip() for part in sql_text.split(";") if part.strip()]
        for index, statement in enumerate(statements, start=1):
            cursor = connection.execute(statement)
            if cursor.description:
                print(f"\nREPORT {index}")
                print_rows(cursor)
        print("\nAll reports and the reconciliation check completed.")
    finally:
        connection.close()

if __name__ == "__main__":
    main()
