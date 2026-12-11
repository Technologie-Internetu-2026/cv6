# Dátový model: predikčné analýzy

## Môj model

Model eviduje predikčné behy nad časovými radmi. Tabuľka `categories` klasifikuje účel predikcie, `predictions` je hlavná entita s cieľovou veličinou, obdobím a nameranou chybou. Tabuľka `tags` obsahuje viacnásobne použiteľné štítky a `prediction_tags` prepája predikcie so štítkami. Jedna predikcia patrí do jednej kategórie; môže mať ľubovoľný počet štítkov.

```mermaid
erDiagram
    categories ||--o{ predictions : classifies
    predictions ||--o{ prediction_tags : has
    tags ||--o{ prediction_tags : labels

    categories {
        int id PK
        varchar name UK
        varchar description
    }
    predictions {
        int id PK
        int category_id FK
        varchar title
        varchar target_name
        date period_start
        date forecast_date
        decimal actual_value
        decimal predicted_value
        decimal error_value
        datetime created_at
    }
    tags {
        int id PK
        varchar name UK
    }
    prediction_tags {
        int prediction_id PK, FK
        int tag_id PK, FK
    }
```

## Čo sa stalo pri mazaní

1. UPDATE jednej kategórie s WHERE zmenil iba pomenovaný záznam a ostatné kategórie zostali nezmenené.
2. DELETE predikcie, ktorá mala riadky v `prediction_tags`, odstránil predikciu aj jej väzby vďaka `ON DELETE CASCADE`.
3. DELETE používaného štítku databáza odmietla, pretože `prediction_tags.tag_id` používa `ON DELETE RESTRICT`.
4. DROP TABLE používanej kategórie databáza odmietla, pretože na ňu odkazuje cudzí kľúč z `predictions`.
5. DELETE bez WHERE nad `prediction_tags` odstránil všetky väzby a následný COUNT(*) vrátil nulu.
6. DROP TABLE nad `prediction_tags` uspel a následný SELECT z nej zlyhal, pretože tabuľka už neexistovala.

## Posúdenie

Nesprávny je návrh B, pretože:

1. `bikes.terrains` ukladá viac hodnôt ako text „les, cesta“, takže nemožno bezpečne vyhľadať ani cudzo-kľúčovo kontrolovať jeden terén a duplicity sa ľahko rozídu.
2. `bikes.type` obsahuje napríklad „horský“ a „Horsky“ ako dve odlišné textové hodnoty; pri 100 a viac bicykloch sa oprava názvu musí robiť vo viacerých riadkoch a môže zanechať nekonzistentné varianty.
3. `bikes.price` je varchar, preto sú hodnoty „12 €“ a „10“ nejednotné a databáza ich nevie spoľahlivo sčítať ani zoradiť numericky.
4. `bikes.since` mieša „jar 2025“ a `2024-03-01`, preto porovnanie dátumov a výpočet veku bicykla nie sú spoľahlivé.
5. Model B neobsahuje primárne/cudzie kľúče ani pravidlá mazania; odstránenie bicykla preto nevie garantovať odstránenie súvisiacich väzieb.