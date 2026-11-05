import os
import re
import subprocess
import sys

def test_files():
    required = ["models.md", "schema.sql", "seed.sql", "queries.sql"]
    missing = [f for f in required if not os.path.exists(f)]
    if missing:
        print(f"[FAIL] Chýbajú súbory: {', '.join(missing)}")
        return False
    print("[OK] Všetky povinné súbory existujú.")
    return True

def test_models():
    with open("models.md", "r", encoding="utf-8") as f:
        txt = f.read()
    
    ok = True
    if "```mermaid" not in txt or "erDiagram" not in txt:
        print("[FAIL] models.md neobsahuje platný blok ```mermaid s erDiagram.")
        ok = False
    if "Čo sa stalo pri mazaní" not in txt:
        print("[FAIL] models.md neobsahuje nadpis 'Čo sa stalo pri mazaní'.")
        ok = False
    if "Posúdenie" not in txt:
        print("[FAIL] models.md neobsahuje nadpis 'Posúdenie'.")
        ok = False
    return ok

def test_sql():
    # Spustenie schema a seed
    try:
        subprocess.run("mysql -u root -proot test_db < schema.sql", shell=True, check=True)
        subprocess.run("mysql -u root -proot test_db < seed.sql", shell=True, check=True)
        subprocess.run("mysql -u root -proot test_db < queries.sql", shell=True, check=True)
        print("[OK] Všetky SQL skripty (schema, seed, queries) úspešne zbehli v MySQL.")
        return True
    except subprocess.CalledProcessError as e:
        print(f"[FAIL] Chyba pri vykonávaní SQL príkazov: {e}")
        return False

if __name__ == "__main__":
    t1 = test_files()
    t2 = test_models()
    t3 = test_sql()
    if not (t1 and t2 and t3):
        sys.exit(1)
    print("Všetky testy úspešne prešli!")