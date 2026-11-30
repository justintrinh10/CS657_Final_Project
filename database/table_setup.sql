BEGIN;

CREATE DATABASE recipe_app;

USE recipe_app;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE wishlist (
    wishlist_id INT PRIMARY KEY,
    user_id INT FOREIGN KEY REFERENCES users(user_id),
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE wishlist_entry (
    wishlist_id INT FOREIGN KEY REFERENCES wishlist(wishlist_id),
    recipe_id INT FOREIGN KEY REFERENCES recipe(recipe_id),
    quantity INT NOT NULL,
    PRIMARY KEY (wishlist_id, recipe_id)
);

CREATE TABLE recipe (
    recipe_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description CHAR(256),
    procedure CHAR(2048),
    total_time TIME,
    servings INT,
    cuisine VARCHAR(64),
    difficulty VARCHAR(32),
);

CREATE TABLE ingredient (
    ingredient_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description CHAR(256),
    price DECIMAL(10, 2),
    calories INT,
);

CREATE TABLE recipe_ingredient_requirement (
    recipe_id INT FOREIGN KEY REFERENCES recipe(recipe_id),
    ingredient_id INT FOREIGN KEY REFERENCES ingredient(ingredient_id),
    quantity DECIMAL(10, 2) NOT NULL,
    units VARCHAR(64),
    PRIMARY KEY (recipe_id, ingredient_id)
)

CREATE TABLE pantry (
    pantry_id INT PRIMARY KEY,
    user_id INT FOREIGN KEY REFERENCES users(user_id),
)

CREATE TABLE pantry_entry (
    pantry_id INT FOREIGN KEY REFERENCES pantry(pantry_id),
    ingredient_id INT FOREIGN KEY REFERENCES ingredient(ingredient_id),
    quantity DECIMAL(10, 2) NOT NULL,
    units VARCHAR(64),
    PRIMARY KEY (pantry_id, ingredient_id)
)

CREATE TABLE dietary_restrictions (
    dietary_id INT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    description CHAR(256),
)

CREATE TABLE user_dietary_restrictions (
    user_id INT FOREIGN KEY REFERENCES users(user_id),
    dietary_id INT FOREIGN KEY REFERENCES dietary_restrictions(dietary_id),
    PRIMARY KEY (user_id, dietary_id)
)

CREATE TABLE ingredient_dietary_restrictions (
    ingredient_id INT FOREIGN KEY REFERENCES ingredient(ingredient_id),
    dietary_id INT FOREIGN KEY REFERENCES dietary_restrictions(dietary_id),
    PRIMARY KEY (ingredient_id, dietary_id)
)

COMMIT;