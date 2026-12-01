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
                FROM ingredient i
                WHERE i.ingredient_id IN (
                    SELECT ingredient_id
                    FROM recipe_ingredient_requirement r
                    WHERE r.recipe_id = %s
                )
                """), (recipe_id,)

            ingredients = cur.fetchall()

            if not ingredients:
                raise HTTPException(
                    status_code=404,
                    detail="Ingredients not found for the given recipe"
                )

            return ingredients
