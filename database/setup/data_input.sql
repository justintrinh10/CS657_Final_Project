\set ON_ERROR_STOP on
\connect recipe_app

BEGIN;

\copy recipe (recipe_id, name, description, procedure_steps, total_time, servings, cuisine, difficulty) FROM 'database/first_50_import/recipes_first_50.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy ingredient (ingredient_id, name, description, price, calories) FROM 'database/first_50_import/ingredients_first_50.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy dietary_restrictions (dietary_id, name, description) FROM 'database/first_50_import/dietary_restrictions_first_50.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy recipe_ingredient_requirement (recipe_id, ingredient_id, quantity, units) FROM 'database/first_50_import/recipe_ingredient_requirements_first_50.csv' WITH (FORMAT csv, HEADER true, NULL '')
\copy ingredient_dietary_restrictions (ingredient_id, dietary_id) FROM 'database/first_50_import/ingredient_dietary_restrictions_first_50.csv' WITH (FORMAT csv, HEADER true, NULL '')

SELECT setval(pg_get_serial_sequence('recipe', 'recipe_id'), COALESCE(MAX(recipe_id), 1), COUNT(*) > 0) FROM recipe;
SELECT setval(pg_get_serial_sequence('ingredient', 'ingredient_id'), COALESCE(MAX(ingredient_id), 1), COUNT(*) > 0) FROM ingredient;
SELECT setval(pg_get_serial_sequence('dietary_restrictions', 'dietary_id'), COALESCE(MAX(dietary_id), 1), COUNT(*) > 0) FROM dietary_restrictions;

-- Sample users are fictional; each password_hash is a bcrypt hash for demo data.
INSERT INTO users (user_id, name, email, username, password_hash) OVERRIDING SYSTEM VALUE VALUES
    (1, 'Alice', 'alice@example.test', 'alice', '1234'),
    (2, 'Mateo', 'mateo@example.test', 'mateo', '1234'),
    (3, 'Priya', 'priya@example.test', 'priya', '1234'),
    (4, 'Daniel', 'daniel@example.test', 'daniel', '1234'),
    (5, 'Sofia', 'sofia@example.test', 'sofia', '1234'),
    (6, 'Jordan', 'jordan@example.test', 'jordan', '1234'),
    (7, 'Amina', 'amina@example.test', 'amina', '1234'),
    (8, 'Ethan', 'ethan@example.test', 'ethan', '1234'),
    (9, 'Olivia', 'olivia@example.test', 'olivia', '1234'),
    (10, 'Noah', 'noah@example.test', 'noah', '1234');

INSERT INTO wishlist (wishlist_id, user_id) OVERRIDING SYSTEM VALUE VALUES
    (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
    (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);

INSERT INTO wishlist_entry (wishlist_id, recipe_id, quantity) VALUES
    (1, 1, 1), (1, 2, 1), (1, 13, 1), (1, 14, 1), (1, 15, 1),
    (2, 5, 1), (2, 6, 1), (2, 7, 1), (2, 8, 1), (2, 9, 1),
    (3, 9, 1), (3, 10, 1), (3, 11, 1), (3, 12, 1), (3, 13, 1),
    (4, 3, 1), (4, 4, 1), (4, 5, 1), (4, 6, 1), (4, 7, 1),
    (5, 16, 1), (5, 17, 1), (5, 18, 1), (5, 19, 1), (5, 20, 1),
    (6, 4, 1), (6, 12, 1), (6, 19, 1), (6, 5, 1), (6, 6, 1),
    (7, 20, 1), (7, 1, 1), (7, 2, 1), (7, 3, 1), (7, 4, 1),
    (8, 15, 1), (8, 16, 1), (8, 17, 1), (8, 18, 1), (8, 19, 1),
    (9, 6, 1), (9, 7, 1), (9, 8, 1), (9, 9, 1), (9, 10, 1),
    (10, 11, 1), (10, 12, 1), (10, 13, 1), (10, 14, 1), (10, 15, 1);

INSERT INTO pantry (pantry_id, user_id) OVERRIDING SYSTEM VALUE VALUES
    (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
    (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);

INSERT INTO pantry_entry (pantry_id, ingredient_id, quantity, units) VALUES
    (1, 1, 2.00, 'lb'), (1, 2, 1.00, 'container'), (1, 3, 2.00, 'each'), (1, 4, 1.00, 'bunch'), (1, 5, 1.00, 'bunch'),
    (2, 6, 1.00, 'lb'), (2, 7, 1.00, 'jar'), (2, 8, 1.00, 'jar'), (2, 9, 1.00, 'container'), (2, 10, 1.00, 'loaf'),
    (3, 11, 4.00, 'each'), (3, 12, 1.00, 'bottle'), (3, 13, 2.00, 'each'), (3, 14, 1.00, 'bottle'), (3, 15, 1.00, 'tub'),
    (4, 16, 1.00, 'bag'), (4, 17, 1.00, 'bottle'), (4, 18, 2.00, 'carton'), (4, 19, 1.00, 'container'), (4, 21, 5.00, 'each'),
    (5, 22, 1.00, 'bunch'), (5, 23, 1.00, 'bunch'), (5, 24, 1.00, 'can'), (5, 25, 1.00, 'carton'), (5, 26, 1.00, 'jar'),
    (6, 27, 1.00, 'jar'), (6, 28, 1.00, 'jar'), (6, 29, 1.00, 'block'), (6, 30, 1.00, 'package'), (6, 31, 1.00, 'box'),
    (7, 32, 1.00, 'loaf'), (7, 33, 1.00, 'lb'), (7, 34, 3.00, 'each'), (7, 35, 1.00, 'bunch'), (7, 36, 1.00, 'bulb'),
    (8, 37, 12.00, 'each'), (8, 38, 1.00, 'pint'), (8, 39, 1.00, 'carton'), (8, 40, 1.00, 'wedge'), (8, 41, 1.00, 'bag'),
    (9, 42, 1.00, 'bottle'), (9, 43, 1.00, 'bottle'), (9, 44, 4.00, 'each'), (9, 45, 1.00, 'jar'), (9, 47, 1.00, 'box'),
    (10, 48, 1.00, 'bottle'), (10, 49, 1.00, 'bottle'), (10, 50, 1.00, 'bottle'), (10, 1, 1.00, 'lb'), (10, 2, 1.00, 'container');

INSERT INTO user_dietary_restrictions (user_id, dietary_id) VALUES
    (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
    (6, 6), (7, 7), (8, 8), (9, 9), (10, 1);

SELECT setval(pg_get_serial_sequence('users', 'user_id'), COALESCE(MAX(user_id), 1), COUNT(*) > 0) FROM users;
SELECT setval(pg_get_serial_sequence('wishlist', 'wishlist_id'), COALESCE(MAX(wishlist_id), 1), COUNT(*) > 0) FROM wishlist;
SELECT setval(pg_get_serial_sequence('pantry', 'pantry_id'), COALESCE(MAX(pantry_id), 1), COUNT(*) > 0) FROM pantry;

COMMIT;