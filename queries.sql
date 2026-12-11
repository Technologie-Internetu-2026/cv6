-- Query 1: 4 records; predikcie s názvom kategórie.
SELECT p.id, p.title, c.name AS category
FROM predictions AS p JOIN categories AS c ON c.id = p.category_id
ORDER BY p.id;

-- Query 2: 4 records; názov cieľovej veličiny a skutočná hodnota.
SELECT title, target_name, actual_value FROM predictions ORDER BY id;

-- upravené: vymenený stĺpec actual_value za predicted_value.
SELECT title, target_name, predicted_value FROM predictions ORDER BY id;

-- Query 3: 3 records; všetky kategórie vrátane popisu.
SELECT id, name, description FROM categories ORDER BY id;

-- Query 4: 4 records; predikcie podľa dátumu od najstaršej.
SELECT title, forecast_date FROM predictions ORDER BY forecast_date ASC;

-- Query 5: 4 records; predikcie od najnovšej.
SELECT title, forecast_date FROM predictions ORDER BY forecast_date DESC;

-- upravené: zmenené zoradenie späť na vzostupné.
SELECT title, forecast_date FROM predictions ORDER BY forecast_date ASC;

-- Query 6: 2 records; predikcie kategórie energy.
SELECT p.title, p.error_value
FROM predictions AS p JOIN categories AS c ON c.id = p.category_id
WHERE c.name = 'energy';

-- Query 7: 3 records; počet predikcií v každej kategórii.
SELECT c.name, COUNT(p.id) AS prediction_count
FROM categories AS c LEFT JOIN predictions AS p ON p.category_id = c.id
GROUP BY c.id, c.name ORDER BY c.name;

-- Query 8: 1 record; kategória s viac než jednou predikciou.
SELECT c.name, COUNT(p.id) AS prediction_count
FROM categories AS c JOIN predictions AS p ON p.category_id = c.id
GROUP BY c.id, c.name HAVING COUNT(p.id) > 1;

-- Query 9: 4 records; hlavná entita s textovou kategóriou.
SELECT p.id, p.title, c.name AS category, p.forecast_date
FROM predictions AS p JOIN categories AS c ON c.id = p.category_id
ORDER BY p.id;

-- upravené: pridaný ďalší stĺpec z hlavnej entity.
SELECT p.id, p.title, c.name AS category, p.forecast_date, p.period_start
FROM predictions AS p JOIN categories AS c ON c.id = p.category_id
ORDER BY p.id;

-- Query 10: 8 records; štítky priradené k predikciám.
SELECT p.title, t.name AS tag
FROM prediction_tags AS pt
JOIN predictions AS p ON p.id = pt.prediction_id
JOIN tags AS t ON t.id = pt.tag_id
ORDER BY p.id, t.name;

-- Query 11: 4 records; počet väzieb každého štítku vrátane nepoužitých.
SELECT t.name, COUNT(pt.prediction_id) AS usage_count
FROM tags AS t LEFT JOIN prediction_tags AS pt ON pt.tag_id = t.id
GROUP BY t.id, t.name ORDER BY t.name;

-- Query 12: 1 record; priemerná absolútna chyba všetkých behov.
SELECT AVG(error_value) AS average_error FROM predictions;

-- upravené: agregačná funkcia AVG zmenená na MAX.
SELECT MAX(error_value) AS maximum_error FROM predictions;

-- upravené: agregačná funkcia AVG zmenená na MIN.
SELECT MIN(error_value) AS minimum_error FROM predictions;

-- Query 13: 4 records; počet predikcií podľa štítku, zoradené podľa názvu.
SELECT t.name, COUNT(pt.prediction_id) AS usage_count
FROM tags AS t LEFT JOIN prediction_tags AS pt ON pt.tag_id = t.id
GROUP BY t.id, t.name ORDER BY t.name;

-- upravené: triedenie podľa počtu použitia zostupne.
SELECT t.name, COUNT(pt.prediction_id) AS usage_count
FROM tags AS t LEFT JOIN prediction_tags AS pt ON pt.tag_id = t.id
GROUP BY t.id, t.name ORDER BY usage_count DESC, t.name ASC;

-- Query 14: 3 records; predikcie vytvorené od marca do septembra 2025.
SELECT id, title, period_start FROM predictions
WHERE period_start BETWEEN '2025-03-01' AND '2025-09-30' ORDER BY period_start;

-- Query 15: 1 record; beh s najväčšou chybou.
SELECT title, error_value FROM predictions
WHERE error_value = (SELECT MAX(error_value) FROM predictions);

-- Query 16 (ručne): 4 records; počet rôznych štítkov priradených ku každému behu.
SELECT p.title, COUNT(DISTINCT pt.tag_id) AS tag_count
FROM predictions AS p LEFT JOIN prediction_tags AS pt ON pt.prediction_id = p.id
GROUP BY p.id, p.title ORDER BY p.id;