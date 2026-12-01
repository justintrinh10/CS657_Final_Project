from fastapi import APIRouter, HTTPException
from psycopg.rows import dict_row

from app.database import get_connection

router = APIRouter()


@router.get("/")
def get_recipes():

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT recipe_id, name, description,
                       total_time, servings, cuisine, difficulty
                FROM recipe
                ORDER BY recipe_id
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
                SELECT *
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

@router.get("/{recipe_id}/ingredients")
def get_recipe_ingredients(recipe_id: int):
    
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT i.name, i.description, i.price, i.calories, r.quantity, r.units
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

            if total_cost is None:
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

            if total_calories is None:
                raise HTTPException(
                    status_code=404,
                    detail="Calories not found for the given recipe"
                )

            return total_calories