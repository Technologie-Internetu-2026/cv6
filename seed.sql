-- Kategórie pre jednotlivé oblasti predikcie.
INSERT INTO categories (id, name, description) VALUES
    (1, 'energy', 'Predikcia spotreby energie'),
    (2, 'sales', 'Predikcia predaja'),
    (3, 'weather', 'Predikcia počasia');

-- Štítky možno kombinovať s ľubovoľným počtom predikcií.
INSERT INTO tags (id, name) VALUES
    (1, 'baseline'),
    (2, 'seasonal'),
    (3, 'regression'),
    (4, 'validated');

-- Tri úvodné predikcie; štvrtý záznam je samostatný INSERT podľa zadania.
INSERT INTO predictions (id, category_id, title, target_name, period_start, forecast_date, actual_value, predicted_value, error_value) VALUES
    (1, 1, 'Zimná spotreba', 'monthly_kwh', '2025-01-01', '2025-02-01', 1250.000, 1190.000, 60.000),
    (2, 2, 'Jarný predaj', 'monthly_units', '2025-03-01', '2025-04-01', 820.000, 855.000, 35.000),
    (3, 1, 'Letná spotreba', 'monthly_kwh', '2025-06-01', '2025-07-01', 940.000, 915.000, 25.000);

INSERT INTO predictions (id, category_id, title, target_name, period_start, forecast_date, actual_value, predicted_value, error_value)
VALUES (4, 3, 'Jesenné zrážky', 'monthly_mm', '2025-09-01', '2025-10-01', 72.500, 68.000, 4.500);

INSERT INTO prediction_tags (prediction_id, tag_id) VALUES
    (1, 1), (1, 2),
    (2, 1), (2, 3),
    (3, 2), (3, 4),
    (4, 1), (4, 4);