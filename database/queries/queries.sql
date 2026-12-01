--- Get all recipes
SELECT *
FROM recipe
ORDER BY name;

--- Get recipe id by name
/* user input user_recipe_name */
SELECT recipe_id
FROM recipe
WHERE name = user_recipe_name;

--- Get all ingredients from recipe
/* user_input user_recipe_id from previous query*/
SELECT i.name, i.description, i.price, i.calories, r.quantity, r.units
FROM ingredient i
WHERE i.ingredient_id IN (
  SELECT ingredient_id
  FROM recipe_ingredient_requirement r
  WHERE r.recipe_id = user_recipe_id
);

--- Get total cost of recipe
/* user_input user_recipe_id from previous query*/

SELECT

