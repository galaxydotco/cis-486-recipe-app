-- ==========================================
-- Meal Planner: recipe data (MySQL 8+)
-- ==========================================
USE MealPlannerDB;
START TRANSACTION;

INSERT INTO tag_categories (category_id, category_name, color_hex) VALUES
(1, 'Dietary', '#369653'),
(2, 'Protein Source', '#C64D4D'),
(3, 'Cuisine', '#3979CF'),
(4, 'Ingredient', '#9363C7'),
(5, 'Nutrition', '#C28A26');

INSERT INTO tags (tag_id, category_id, tag_name) VALUES
(1, 1, 'Vegan'), (2, 1, 'Vegetarian'),
(3, 2, 'Chicken'), (4, 2, 'Beef'),
(5, 3, 'Japanese-inspired'), (6, 3, 'Indian-inspired'),
(7, 4, 'Chickpeas'), (8, 4, 'Rice'),
(9, 5, 'High-Protein'), (10, 5, 'Low-Carb');

INSERT INTO ingredients (ingredient_id, ingredient_name) VALUES
(1, 'Chicken breast'), (2, 'Rice, dry'), (3, 'Soy sauce'),
(4, 'Garlic'), (5, 'Olive oil'), (6, 'Chickpeas, cooked and drained'),
(7, 'Crushed tomatoes'), (8, 'Curry powder'), (9, 'Ground beef'),
(10, 'Bell pepper'), (11, 'Onion'), (12, 'Water');

INSERT INTO recipes (recipe_id, recipe_name, description, instructions,
    base_servings, calories_per_serving, protein_per_serving,
    carbs_per_serving, fat_per_serving, prep_time, cook_time, source_url) VALUES
(1, 'Japanese-Inspired Chicken Rice Bowl', 'Chicken over rice with garlic and soy sauce.',
 'Cook rice according to package directions. Heat oil, cook diced chicken to 165 F, add garlic and soy sauce, and serve over rice.',
 2, NULL, NULL, NULL, NULL, 10, 20, NULL),
(2, 'Chickpea Tomato Curry', 'A plant-based chickpea and tomato curry.',
 'Heat oil and soften chopped onion and garlic. Add curry powder, tomatoes, chickpeas and water. Simmer until thickened.',
 4, NULL, NULL, NULL, NULL, 10, 25, NULL),
(3, 'Beef and Pepper Skillet', 'Ground beef with peppers and onion.',
 'Heat oil and cook ground beef to 160 F. Add chopped peppers, onion and garlic. Cook until vegetables are tender.',
 2, NULL, NULL, NULL, NULL, 10, 15, NULL);

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(1, 1, 300, 'g'), (1, 2, 120, 'g'), (1, 3, 2, 'tbsp'),
(1, 4, 2, 'clove'), (1, 5, 1, 'tbsp'), (1, 12, 240, 'ml'),
(2, 6, 480, 'g'), (2, 7, 400, 'g'), (2, 8, 2, 'tbsp'),
(2, 4, 3, 'clove'), (2, 5, 1, 'tbsp'), (2, 11, 150, 'g'), (2, 12, 120, 'ml'),
(3, 9, 300, 'g'), (3, 10, 200, 'g'), (3, 11, 100, 'g'),
(3, 4, 2, 'clove'), (3, 5, 1, 'tbsp');

-- Nutrition tags are defined but not assigned until nutrition is verified.
INSERT INTO recipe_tags (recipe_id, tag_id) VALUES
(1, 3), (1, 5), (1, 8),
(2, 1), (2, 2), (2, 6), (2, 7),
(3, 4);

-- Leave meal_plans empty until a user creates a plan.
COMMIT;

USE MealPlannerDB;
START TRANSACTION;

-- ==========================================
-- RECPIE 001: Chicken Alfredo
-- ==========================================
-- 1. Create recipe
INSERT INTO recipes (
    recipe_id, recipe_name, description, instructions,
    base_servings, calories_per_serving,
    protein_per_serving, carbs_per_serving,
    fat_per_serving, prep_time, cook_time,
    source_url, image_url
)
VALUES (
    1, 'Chicken Alfredo',
    'Pan-fried chicken breasts, noodles, and creamy alfredo sauce.',
    '1: Make the noodles: Bring a large pot of salted water to a boil. Add the fettuccine and cook until al dente according to package directions, usually 10 minutes. Reserve 1/2 cup of the cooking water, then drain well. Set aside.
2: Make the chicken: Season chicken breasts with the Italian seasoning, salt, and pepper.
3: Warm the olive oil over medium-high heat in a large nonstick skillet. Once it’s shimmering, swirl the pan to evenly distribute. Add the chicken and leave it undisturbed for 5-7 minutes, until the bottom is golden-brown. Flip over and add in 1 tablespoon of butter between them, picking up the pan to give it a gentle swirl to distribute. Continue cooking for another 5-7 minutes (or an internal temperature reaches 165 degrees F.)
4: Transfer the chicken to a cutting board and let rest for 3 minutes. Cut into 1/2-inch-thick slices. Tent with foil while you prepare the sauce.
5: Make the Alfredo sauce: In the same pan, over medium-low heat, add the butter and cream; whisk until butter has melted.
6: Add in the minced garlic, garlic powder, Italian seasoning, salt, and pepper; whisk until combined and smooth.
7: Bring to a gentle simmer (do not boil) and cook for 3-4 minutes, whisking constantly, until it starts to thicken.
8: Stir in the parmesan cheese just until melted and the sauce is smooth. (If the sauce ends up too thick, add some of the reserved pasta cooking water, a few tablespoons at a time, to thin it out.)
9: Assemble: Take sauce off the heat and immediately toss with the cooked fettuccine noodles.
10: Divide the pasta among serving bowls and top with a few slices of chicken. Garnish with parsley, more Parmesan, and black pepper if desired.',
    6, 919,
    39, 45,
    65, 20, 18,
    'https://bellyfull.net/chicken-alfredo-recipe/', 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.gimmesomeoven.com%2Falfredo-sauce%2F&ved=0CBcQjRxqFwoTCMD-zNPSv5gDFQAAAAAdAAAAABA4&opi=89978449'
);

-- 2. Register ingredients (skip existing names)
INSERT IGNORE INTO ingredients (ingredient_name)
VALUES
    ('Fettuccine pasta'),
    ('Chicken breast'),
    ('Italian seasoning'),
    ('Salt'),
    ('Pepper'),
    ('Extra-virgin olive oil'),
    ('Butter'),
    ('Heavy whipping cream'),
    ('Garlic'),
    ('Garlic Powder'),
    ('Parmesan');

-- 3. Associate ingredients with recipe
INSERT INTO recipe_ingredients
    (recipe_id, ingredient_id, quantity, unit, notes)
VALUES
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Fettuccine pasta'),
     16, 'oz', NULL),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Chicken breast'),
     1, 'lb', 'Boneless, Skinless'),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Italian seasoning'),
     1, 'tsp', NULL),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Salt'),
     1, 'tsp', NULL),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Pepper'),
     NULL, 'tsp', NULL),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Extra-virgin olive oil'),
     2, 'tbsp', NULL),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Butter'),
     NULL, 'cup', NULL),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Heavy whipping cream'),
     2, 'cup', NULL),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Garlic'),
     1, 'clove', 'Minced'),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Garlic Powder'),
     1, 'tsp', NULL),
    (1,
     (SELECT ingredient_id FROM ingredients
      WHERE ingredient_name = 'Parmesan'),
     2, 'cup', 'Freshly grated preferred');

-- 4. Register tags (skip existing tags)
INSERT IGNORE INTO tags (category_id, tag_name)
VALUES
    ((SELECT category_id FROM tag_categories
      WHERE category_name = 'Protein Source'), 'Chicken'),
    ((SELECT category_id FROM tag_categories
      WHERE category_name = 'Cuisine'), 'Italian'),
    ((SELECT category_id FROM tag_categories
      WHERE category_name = 'Ingredient'), 'Pasta'),
    ((SELECT category_id FROM tag_categories
      WHERE category_name = 'Ingredient'), 'Cheese');

-- 5. Associate tags with recipe
INSERT INTO recipe_tags (recipe_id, tag_id)
VALUES
    (1,
     (SELECT t.tag_id FROM tags t
      JOIN tag_categories tc ON t.category_id = tc.category_id
      WHERE t.tag_name = 'Chicken'
        AND tc.category_name = 'Protein Source')),
    (1,
     (SELECT t.tag_id FROM tags t
      JOIN tag_categories tc ON t.category_id = tc.category_id
      WHERE t.tag_name = 'Italian'
        AND tc.category_name = 'Cuisine')),
    (1,
     (SELECT t.tag_id FROM tags t
      JOIN tag_categories tc ON t.category_id = tc.category_id
      WHERE t.tag_name = 'Pasta'
        AND tc.category_name = 'Ingredient')),
    (1,
     (SELECT t.tag_id FROM tags t
      JOIN tag_categories tc ON t.category_id = tc.category_id
      WHERE t.tag_name = 'Cheese'
        AND tc.category_name = 'Ingredient'));

COMMIT;
