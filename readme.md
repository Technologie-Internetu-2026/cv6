# Cvičenie 06: Relačné databázy a SQL

Úlohy na cvičenie cv06. Všetky SQL skripty a modely sa testujú priamo v rozhraní **Adminer**. 

> **Dôležité upozornenie:** Z tohto repository sa na server `sigma` **nič nenahráva** (okrem nástroja `adminer.php` v úlohe 7.1). Repozitár obsahuje iba SQL súbory a `models.md`.

---

## Rýchly prehľad a odkazy

- **Zadanie cv06 v Classroom:** [Prijať zadanie cv06](#) *(platí pre skupiny B. Stehlíkovej; ostatné skupiny podľa inštrukcií cvičiaceho)*
- **Pracovný adresár na serveri:** `~/web/ti/cv06`
- **Súbory v repozitári:**
  - `schema.sql` – DDL štruktúra databázy (tabuľky, kľúče, integrity)
  - `seed.sql` – Vstupné testovacie dáta
  - `queries.sql` – SQL dopyty a ich úpravy
  - `models.md` – Návrh modelu, Mermaid diagram, pozorovania k mazaniu a posúdenie modelov

---

## 📝 Zoznam úloh

### Úloha 7.1: Adminer
- [ ] Postupuj podľa **návodu 03 Sigma (časť 4)**.
- [ ] Stiahni verziu *Adminer for MySQL*, premenuj súbor na `adminer.php` a nahraj ho do svojho webového priestoru.
- [ ] Prihlás sa do Adminera (heslo k databáze dostaneš na cvičení).
- [ ] V ľavom menu klikni na názov svojej databázy a otvor odkaz **SQL command**.

### Úloha 7.2: Príprava repozitára
- [ ] Prijmi zadanie v Classroom 50.
- [ ] Naklonuj repository do lokálneho prostredia / `~/web/ti/cv06` podľa **návodu 04 Odovzdávanie (časti 2 a 3)**.
- [ ] Skontroluj prítomnosť prázdnych súborov: `schema.sql`, `seed.sql`, `queries.sql` a `models.md` s tromi pripravenými nadpismi.

### Úloha 7.3: Dátový model (`models.md`)
- [ ] Použi prompt z **Ukážky 5** so svojou témou a možnosťami z `content/register.php` (z cv05).
- [ ] Výsledok vlož do `models.md` pod nadpis `## Môj model`:
  - Textový opis modelu.
  - Mermaid diagram (uzatvorený v bloku ```mermaid ... ```).
- [ ] Skontroluj dodržanie architektúry:
  - Tvar **1 + 2 + 1** (1 lookup tabuľka, 1 hlavná entita, 1 pivot/väzbová tabuľka, 1 lookup tabuľka M:N).
  - Názvoslovie: výhradne v angličtine, malé písmená (`snake_case`), cudzie kľúče s koncovkou `_id`.
- [ ] Over vykreslenie Mermaid diagramu priamo na GitHube po pushnutí.

### Úloha 7.4: Schéma a dáta (`schema.sql`, `seed.sql`)
- [ ] Vygeneruj SQL pomocou promptu z **Ukážky 6** pre svoj model.
- [ ] Ulož definície do `schema.sql` a vkladanie dát do `seed.sql`.
- [ ] Namiesto zástupného komentára `-- DOPLŇ: štvrtý record` doplň vlastný 4. záznam ako samostatný príkaz `INSERT`.
- [ ] V Admineri v **SQL command** spusti najprv `schema.sql`, následne `seed.sql`.
- [ ] V Admineri cez *Select data* skontroluj obsah tabuliek a over definované cudzie kľúče (Foreign Keys) pod stĺpcami hlavnej entity.

### Úloha 7.5: Dopytovanie (`queries.sql`)
- [ ] Vygeneruj SQL dopyty pomocou promptu z **Ukážky 7** a ulož do `queries.sql`.
- [ ] Spusti postupne každú query v Admineri.
- [ ] Nad každú query vlož komentár s počtom vrátených riadkov (napr. `-- 4 records`).
- [ ] Porovnaj výsledky s teóriou (počet stĺpcov, správanie `NULL`, `LIMIT 1`).
- [ ] **Query 16 napíš samostatne rukou.**

### Úloha 7.6: Úpravy výpisov rukou (`queries.sql`)
V `queries.sql` vykonaj požadované úpravy. Každú upravenú verziu vlož **priamo pod pôvodnú query** s komentárom `-- upravené: <popis zmeny>`:
- [ ] **Query 2:** Zameň jeden stĺpec (column) za iný.
- [ ] **Query 5:** Zmeň smer zoradenia (`ASC` $\leftrightarrow$ `DESC`).
- [ ] **Query 12:** Vymeň agregačnú funkciu `AVG` za `MAX` a potom za `MIN`.
- [ ] **Query 9:** Pridaj ďalší stĺpec z hlavnej entity (napr. dátum).
- [ ] **Query 13:** Nahraď triedenie podľa názvu lookup tabuľky triedením podľa počtu zostupne (`ORDER BY <alias_poctu> DESC`; ak chýba, doplň).

### Úloha 7.7: Mazanie a integritné pravidlá
Vyskúšaj správanie databázy podľa **Ukážky 4**:
1. `UPDATE` jednej konkrétnej hodnoty s klauzulou `WHERE`.
2. `DELETE` záznamu hlavnej entity, ktorý sa nachádza v pivot tabuľke (sleduj dopad na pivot tabuľku).
3. `DELETE` záznamu z lookup tabuľky, ktorý sa aktívne používa (analyzuj chybové hlásenie).
4. `DROP TABLE` používanej lookup tabuľky (analyzuj chybové hlásenie).
5. `DELETE` bez klauzuly `WHERE` nad pivot tabuľkou a overenie cez `SELECT COUNT(*)`.
6. `DROP TABLE` nad pivot tabuľkou a následný pokus o `SELECT` z nej.

> ✍️ **Do `models.md`** pod nadpis `## Čo sa stalo pri mazaní` napíš ku každému zo 6 krokov presne **jednu vetu** sumarizujúcu výsledok.  
> 🔄 Po otestovaní obnov stav spustením `schema.sql` a `seed.sql`.

---

## 🚲 Úloha 7.8: Posúdenie dvoch modelov (Požičovňa bicyklov)

Pod nadpis `## Posúdenie` v súbore `models.md` uveď, **ktorý model je nesprávny** a napíš **minimálne 3 konkrétne dôvody** (konkrétne stĺpce, konkrétne záznamy, dôsledky škálovania pri 100+ bicykloch).

### Návrh A (Relačný návrh)

```
[types] (id PK, name)
   ▲
   │ (bikes.type_id → types.id ON DELETE RESTRICT)
[bikes] (id PK, name, type_id FK, size, price_per_day, since, note)
   ▲
   │ (bike_terrains.bike_id → bikes.id ON DELETE CASCADE)
[bike_terrains] (bike_id PK/FK, terrain_id PK/FK)
   │ (bike_terrains.terrain_id → terrains.id ON DELETE RESTRICT)
   ▼
[terrains] (id PK, name)
```

- **Integritné pravidlá:**
  - `bikes.type_id → types.id ON DELETE RESTRICT`
  - `bike_terrains.bike_id → bikes.id ON DELETE CASCADE`
  - `bike_terrains.terrain_id → terrains.id ON DELETE RESTRICT`

### Návrh B (Nenormalizovaný návrh)

- Tabuľka **`bikes`**:
  - `name` (varchar)
  - `type` (varchar)
  - `terrains` (varchar)
  - `price` (varchar)
  - `since` (varchar)
- Tabuľka **`types`**: `name` (varchar)
- Tabuľka **`terrains`**: `name` (varchar)

**Ukážka dát v `bikes` (Model B):**
- `('Trek 500', 'horský', 'les, cesta', '12 €', 'jar 2025')`
- `('Kona Dew', 'Horsky', 'cesta', '10', '2024-03-01')`

---

## 🚀 Úloha 7.9: Odovzdanie (Git)

- [ ] Commituj zmeny priebežne po každej dokončenej úlohe (podľa **návodu 04, časť 5**).
- [ ] Pushni zmeny do vzdialeného repozitára na GitHube.
- [ ] Skontroluj výsledky automatizovaných testov (časť 6).

---

## 🎯 Hodnotenie (Max. 1 bod)

Podmienky na získanie plného počtu bodov:
1. **`models.md`**:
   - Model v tvare 1 + 2 + 1 (textový opis aj funkčný Mermaid blok).
   - Pozorovania z mazania (6 viet k úlohe 7.7).
   - Posúdenie modelov A vs. B s 3 vecnými argumentmi (úloha 7.8).
2. **`schema.sql`**:
   - Minimálne 4 tabuľky, správne primárne/cudzie kľúče a pravidlá `ON DELETE`.
3. **`seed.sql`**:
   - Vstupné testovacie dáta vrátane ručne doplneného 4. záznamu.
4. **`queries.sql`**:
   - 16 funkčných dopytov s komentármi počtu výsledkov.
   - Manuálne upravené dopyty podľa úlohy 7.6.
   - Všetky skripty musia bezchybne zbehnúť v prostredí Adminer.
5. **Termín:** Commit & push najneskôr do začiatku nasledujúceho cvičenia.