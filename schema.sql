-- ==========================================
-- Meal Planner: database structure (MySQL 8+)
-- ==========================================

CREATE DATABASE IF NOT EXISTS MealPlannerDB CHARACTER SET utf8mb4;
USE MealPlannerDB;

CREATE TABLE IF NOT EXISTS recipes (
    recipe_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_name VARCHAR(150) NOT NULL,
    description TEXT,
    instructions TEXT NOT NULL,
    base_servings INT NOT NULL CHECK (base_servings > 0),
    calories_per_serving DECIMAL(8,2) CHECK (calories_per_serving >= 0),
    protein_per_serving DECIMAL(8,2) CHECK (protein_per_serving >= 0),
    carbs_per_serving DECIMAL(8,2) CHECK (carbs_per_serving >= 0),
    fat_per_serving DECIMAL(8,2) CHECK (fat_per_serving >= 0),
    prep_time INT CHECK (prep_time >= 0),
    cook_time INT CHECK (cook_time >= 0),
    image_url VARCHAR(500),
    source_url VARCHAR(500),
    INDEX idx_recipe_calories (calories_per_serving)
);

CREATE TABLE IF NOT EXISTS ingredients (
    ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
    ingredient_name VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS recipe_ingredients (
    recipe_id INT NOT NULL,
    ingredient_id INT NOT NULL,
    quantity DECIMAL(10,3) CHECK (quantity > 0),
    unit VARCHAR(30),
    notes VARCHAR(255),
    PRIMARY KEY (recipe_id, ingredient_id),
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(ingredient_id)
);

CREATE TABLE IF NOT EXISTS tag_categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    color_hex CHAR(7) NOT NULL
);

CREATE TABLE IF NOT EXISTS tags (
    tag_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    tag_name VARCHAR(80) NOT NULL,
    UNIQUE (category_id, tag_name),
    FOREIGN KEY (category_id) REFERENCES tag_categories(category_id)
);

CREATE TABLE IF NOT EXISTS recipe_tags (
    recipe_id INT NOT NULL,
    tag_id INT NOT NULL,
    PRIMARY KEY (recipe_id, tag_id),
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(tag_id) ON DELETE CASCADE
);

-- Single-user prototype; multiple meals may be assigned to a date.
CREATE TABLE IF NOT EXISTS meal_plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_id INT NOT NULL,
    meal_date DATE NOT NULL,
    meal_type VARCHAR(20) NOT NULL,
    servings INT NOT NULL CHECK (servings > 0),
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id),
    INDEX idx_meal_date (meal_date)
);

