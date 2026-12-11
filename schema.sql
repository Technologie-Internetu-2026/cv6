-- Relačná schéma pre predikčné behy; spusti v databáze vytvorenej v Admineri.
DROP TABLE IF EXISTS prediction_tags;
DROP TABLE IF EXISTS predictions;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS categories;

CREATE TABLE IF NOT EXISTS categories (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(80) NOT NULL,
    description VARCHAR(255) NOT NULL DEFAULT '',
    PRIMARY KEY (id),
    UNIQUE KEY uq_categories_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS tags (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(60) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_tags_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS predictions (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    category_id INT UNSIGNED NOT NULL,
    title VARCHAR(120) NOT NULL,
    target_name VARCHAR(100) NOT NULL,
    period_start DATE NOT NULL,
    forecast_date DATE NOT NULL,
    actual_value DECIMAL(12, 3) NOT NULL,
    predicted_value DECIMAL(12, 3) NOT NULL,
    error_value DECIMAL(12, 3) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_predictions_category (category_id),
    KEY idx_predictions_forecast_date (forecast_date),
    CONSTRAINT fk_predictions_category FOREIGN KEY (category_id)
        REFERENCES categories (id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS prediction_tags (
    prediction_id INT UNSIGNED NOT NULL,
    tag_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (prediction_id, tag_id),
    KEY idx_prediction_tags_tag (tag_id),
    CONSTRAINT fk_prediction_tags_prediction FOREIGN KEY (prediction_id)
        REFERENCES predictions (id) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_prediction_tags_tag FOREIGN KEY (tag_id)
        REFERENCES tags (id) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;