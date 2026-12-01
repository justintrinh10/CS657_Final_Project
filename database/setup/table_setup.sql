-- CREATE DATABASE recipe_app;
-- \c recipe_app

BEGIN;

CREATE TABLE users (
    user_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(100) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE recipe (
    recipe_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(256),
    procedure_steps TEXT,
    total_time INTERVAL,
    servings INT,
    cuisine VARCHAR(64),
    difficulty VARCHAR(32)
);

CREATE TABLE ingredient (
    ingredient_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(256),
    price NUMERIC(10, 2),
    calories INT
);

CREATE TABLE recipe_ingredient_requirement (
    recipe_id INT REFERENCES recipe(recipe_id) ON DELETE CASCADE,
    ingredient_id INT REFERENCES ingredient(ingredient_id) ON DELETE RESTRICT,
    quantity NUMERIC(10, 2) NOT NULL,
    units VARCHAR(64),
    PRIMARY KEY (recipe_id, ingredient_id)
);

CREATE TABLE wishlist (
    wishlist_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
    create_time TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE wishlist_entry (
    wishlist_id INT REFERENCES wishlist(wishlist_id) ON DELETE CASCADE,
    recipe_id INT REFERENCES recipe(recipe_id) ON DELETE CASCADE,
    quantity INT NOT NULL DEFAULT 1,
    PRIMARY KEY (wishlist_id, recipe_id)
);

CREATE TABLE pantry (
    pantry_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE pantry_entry (
    pantry_id INT REFERENCES pantry(pantry_id) ON DELETE CASCADE,
    ingredient_id INT REFERENCES ingredient(ingredient_id) ON DELETE RESTRICT,
    quantity NUMERIC(10, 2) NOT NULL,
    units VARCHAR(64),
    PRIMARY KEY (pantry_id, ingredient_id)
);

CREATE TABLE dietary_restrictions (
    dietary_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    description VARCHAR(256)
);

CREATE TABLE user_dietary_restrictions (
    user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
    dietary_id INT REFERENCES dietary_restrictions(dietary_id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, dietary_id)
);

CREATE TABLE ingredient_dietary_restrictions (
    ingredient_id INT REFERENCES ingredient(ingredient_id) ON DELETE CASCADE,
    dietary_id INT REFERENCES dietary_restrictions(dietary_id) ON DELETE CASCADE,
    PRIMARY KEY (ingredient_id, dietary_id)
);

COMMIT;