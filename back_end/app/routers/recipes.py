from fastapi import APIRouter, HTTPException
from psycopg.rows import dict_row

from app.database import get_connection

router = APIRouter()


@router.get("/")
def get_recipes():

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT recipe_id, name, description, total_time, servings, cuisine, difficulty, procedure_steps
                FROM recipe
                ORDER BY recipe_id
            """)

            return cur.fetchall()

@router.get("/dietary_restrictions")
def get_dietary_restrictions():

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT dietary_id, name
                FROM dietary_restrictions
                ORDER BY name
            """)

            return cur.fetchall()

@router.get("/cuisines")
def get_cuisines():

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT DISTINCT cuisine
                FROM recipe
                WHERE cuisine IS NOT NULL
                ORDER BY cuisine
            """)

            return cur.fetchall()

@router.get("/ingredients")
def get_ingredient_options():
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:
            cur.execute("""
                SELECT ingredient_id, name
                FROM ingredient
                ORDER BY name
            """)

            return cur.fetchall()

@router.get("/get_recipe_id_by_name/{recipe_name}")
def get_recipe_by_name(recipe_name: str):

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT recipe_id
                FROM recipe
                WHERE name = %s
            """, (recipe_name,))

            recipe = cur.fetchone()

            if recipe is None:
                raise HTTPException(
                    status_code=404,
                    detail="Recipe not found"
                )

            return recipe

@router.get("/{recipe_id}")
def get_recipe(recipe_id: int):

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT recipe_id, name, description, total_time, servings, cuisine, difficulty, procedure_steps
                FROM recipe
                WHERE recipe_id = %s
            """, (recipe_id,))

            recipe = cur.fetchone()

            if recipe is None:
                raise HTTPException(
                    status_code=404,
                    detail="Recipe not found"
                )

            return recipe

@router.get("/search/{search_name}")
def search_recipes(search_name: str):
    
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT recipe_id, name, description, total_time, servings, cuisine, difficulty, procedure_steps
                FROM recipe
                WHERE name ILIKE %s
            """, (f"%{search_name}%",))

            recipes = cur.fetchall()

            if not recipes:
                raise HTTPException(
                    status_code=404,
                    detail="No recipes found matching the search criteria"
                )

            return recipes

@router.get("/{recipe_id}/ingredients")
def get_recipe_ingredients(recipe_id: int):
    
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT i.ingredient_id, i.name, i.description, i.price, i.calories, r.quantity, r.units
                FROM ingredient AS i
                JOIN recipe_ingredient_requirement AS r
                    ON r.ingredient_id = i.ingredient_id
                WHERE r.recipe_id = %s
            """, (recipe_id,))

            ingredients = cur.fetchall()

            if not ingredients:
                raise HTTPException(
                    status_code=404,
                    detail="Ingredients not found for the given recipe"
                )

            return ingredients

@router.get("/{recipe_id}/cost")
def get_recipe_cost(recipe_id: int):
    
    with get_connection() as conn:
        with conn.cursor() as cur:

            cur.execute("""
                SELECT SUM(i.price * r.quantity) AS total_cost
                FROM ingredient AS i
                JOIN recipe_ingredient_requirement AS r
                    ON r.ingredient_id = i.ingredient_id
                WHERE r.recipe_id = %s
            """, (recipe_id,))

            total_cost = cur.fetchone()

            if total_cost[0] is None:
                raise HTTPException(
                    status_code=404,
                    detail="Cost not found for the given recipe"
                )

            return total_cost

@router.get("/{recipe_id}/calories")
def get_recipe_calories(recipe_id: int):
    
    with get_connection() as conn:
        with conn.cursor() as cur:

            cur.execute("""
                SELECT SUM(i.calories * r.quantity) AS total_calories
                FROM ingredient AS i
                JOIN recipe_ingredient_requirement AS r
                    ON r.ingredient_id = i.ingredient_id
                WHERE r.recipe_id = %s
            """, (recipe_id,))

            total_calories = cur.fetchone()

            if total_calories[0] is None:
                raise HTTPException(
                    status_code=404,
                    detail="Calories not found for the given recipe"
                )

            return total_calories

@router.get("/{recipe_id}/dietary_restrictions")
def get_recipe_dietary_restrictions(recipe_id: int):

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT DISTINCT d.name
                FROM dietary_restrictions AS d
                JOIN ingredient_dietary_restrictions AS i
                    ON i.dietary_id = d.dietary_id
                JOIN recipe_ingredient_requirement AS r
                    ON r.ingredient_id = i.ingredient_id
                WHERE r.recipe_id = %s
            """, (recipe_id,))

            dietary_restrictions = cur.fetchall()

            if not dietary_restrictions:
                raise HTTPException(
                    status_code=404,
                    detail="Dietary restrictions not found for the given recipe"
                )

            return dietary_restrictions

@router.get("/get_recipes_by_cuisine/{cuisine_name}")
def get_recipes_by_cuisine(cuisine_name: str):

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT recipe_id
                FROM recipe
                WHERE cuisine = %s
            """, (cuisine_name,))

            recipes = cur.fetchall()

            return recipes

@router.get("/get_dietary_restriction_id_by_name/{dietary_restriction_name}")
def get_dietary_restriction_id_by_name(dietary_restriction_name: str):

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT dietary_id
                FROM dietary_restrictions
                WHERE name = %s
            """, (dietary_restriction_name,))

            dietary_restriction = cur.fetchone()

            if not dietary_restriction:
                raise HTTPException(
                    status_code=404,
                    detail="Dietary restriction not found"
                )

            return dietary_restriction

@router.get("/get_recipes_without_dietary_restriction/{dietary_id}")
def get_recipes_by_dietary_restriction(dietary_id: int):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT DISTINCT r.recipe_id
                FROM recipe AS r
                EXCEPT
                SELECT DISTINCT r.recipe_id
                FROM recipe AS r
                JOIN recipe_ingredient_requirement AS ri
                    ON ri.recipe_id = r.recipe_id
                JOIN ingredient_dietary_restrictions AS i
                    ON i.ingredient_id = ri.ingredient_id
                WHERE i.dietary_id = %s
            """, (dietary_id,))

            recipes = cur.fetchall()

            return recipes