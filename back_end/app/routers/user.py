from fastapi import APIRouter, HTTPException
from pydantic import BaseModel, Field
from psycopg.errors import ForeignKeyViolation, UniqueViolation
from psycopg.rows import dict_row

from app.database import get_connection

router = APIRouter()

@router.get("/")
def get_users():

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT user_id, name, email, username, created_at
                FROM users
                ORDER BY user_id
            """)

            return cur.fetchall()

@router.get("/{user_id}")
def get_user(user_id: int):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT user_id, name, email, username, created_at
                FROM users
                WHERE user_id = %s
            """, (user_id,))

            user = cur.fetchone()

            if user is None:
                raise HTTPException(
                    status_code=404,
                    detail="User not found"
                )

            return user

@router.get("/get_user_id_by_username/{username}")
def get_user_id_by_username(username: str):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT user_id
                FROM users
                WHERE username = %s
            """, (username,))

            user = cur.fetchone()

            if user is None:
                raise HTTPException(
                    status_code=404,
                    detail="User not found"
                )

            return user

@router.get("/get_user_id_by_email/{email}")
def get_user_id_by_email(email: str):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT user_id
                FROM users
                WHERE email = %s
            """, (email,))

            user = cur.fetchone()

            if user is None:
                raise HTTPException(
                    status_code=404,
                    detail="User not found"
                )

            return user

class PasswordCheck(BaseModel):
    user_id: int
    password: str


@router.post("/password_match")
def password_match(credentials: PasswordCheck):
    if user_exists(credentials.user_id) is False:
        raise HTTPException(
            status_code=404,
            detail="User not found"
        )

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT user_id, password_hash
                FROM users
                WHERE user_id = %s
            """, (credentials.user_id,))

            user = cur.fetchone()

            if user["password_hash"] != credentials.password:
                raise HTTPException(
                    status_code=401,
                    detail="Password does not match"
                )

            return {"user_id": user["user_id"]}


class UserCreate(BaseModel):
    name: str
    email: str
    username: str
    password: str

class PantryEntryCreate(BaseModel):
    ingredient_id: int
    quantity: float = Field(gt=0)

@router.post("/create_user")
def create_user(user: UserCreate):
    with get_connection() as conn:
        with conn.cursor() as cur:
            try:
                cur.execute(
                    """
                    INSERT INTO users (name, email, username, password_hash)
                    VALUES (%s, %s, %s, %s)
                    RETURNING user_id, name, email, username, created_at;
                    """,
                    (
                        user.name,
                        user.email,
                        user.username,
                        user.password,
                    )
                )

                new_user = cur.fetchone()

                cur.execute("""
                INSERT INTO wishlist (user_id)
                VALUES (%s)
                """, (new_user[0],))

                cur.execute("""
                INSERT INTO pantry (user_id)
                VALUES (%s)
                """, (new_user[0],))

                return {
                    "user_id": new_user[0],
                    "name": new_user[1],
                    "email": new_user[2],
                    "username": new_user[3],
                    "created_at": new_user[4]
                }

            except UniqueViolation:
                conn.rollback()
                raise HTTPException(
                    status_code=404,
                    detail="Username or email already exists"
                )

@router.post("/add_dietary_restriction/{user_id}/{restriction}")
def add_dietary_restriction(user_id: int, restriction: str):
    with get_connection() as conn:
        with conn.cursor() as cur:
            try:
                cur.execute(
                    """
                    INSERT INTO user_dietary_restrictions (user_id, dietary_id)
                    SELECT %s, dietary_id
                    FROM dietary_restrictions
                    WHERE name = %s
                    """,
                    (user_id, restriction)
                )
                if cur.rowcount == 0:
                    conn.rollback()
                    raise HTTPException(
                        status_code=404,
                        detail="Dietary restriction not found"
                    )
                conn.commit()
                return {"message": "Dietary restriction added successfully"}
            except HTTPException:
                raise
            except UniqueViolation:
                conn.rollback()
                raise HTTPException(
                    status_code=409,
                    detail="Dietary restriction already added"
                )
            except ForeignKeyViolation:
                conn.rollback()
                raise HTTPException(
                    status_code=404,
                    detail="User not found"
                )

@router.get("/get_dietary_restrictions/{user_id}")
def get_dietary_restrictions(user_id: int):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT d.dietary_id, d.name
                FROM dietary_restrictions d
                JOIN user_dietary_restrictions ud
                    ON d.dietary_id = ud.dietary_id
                WHERE ud.user_id = %s
            """, (user_id,))

            dietary_restrictions = cur.fetchall()

            return dietary_restrictions

@router.delete("/remove_dietary_restriction/{user_id}/{dietary_id}")
def remove_dietary_restriction(user_id: int, dietary_id: int):
    with get_connection() as conn:
        with conn.cursor() as cur:
            try:
                cur.execute(
                    """
                    DELETE FROM user_dietary_restrictions
                    WHERE user_id = %s AND dietary_id = %s
                    """,
                    (user_id, dietary_id)
                )
                conn.commit()
                return {"message": "Dietary restriction removed successfully"}
            except Exception:
                conn.rollback()
                raise HTTPException(
                    status_code=400,
                    detail="Failed to remove dietary restriction"
                )

def user_exists(user_id: int) -> bool:
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "SELECT 1 FROM users WHERE user_id = %s",
                (user_id,)
            )
            return cur.fetchone() is not None

@router.get("/{user_id}/possible_recipes_dietary_restrictions")
def get_possible_recipes_dietary_restrictions(user_id: int):
    if not user_exists(user_id):
        raise HTTPException(status_code=404, detail="User not found")
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT r.recipe_id
                FROM recipe AS r
                EXCEPT
                SELECT r.recipe_id
                FROM recipe AS r
                JOIN recipe_ingredient_requirement AS ri
                    ON r.recipe_id = ri.recipe_id
                JOIN ingredient_dietary_restrictions AS id
                    ON ri.ingredient_id = id.ingredient_id
                JOIN user_dietary_restrictions AS ud
                    ON id.dietary_id = ud.dietary_id
                WHERE ud.user_id = %s
            """, (user_id, ))

            possible_recipes = cur.fetchall()

            if not possible_recipes:
                raise HTTPException(
                    status_code=404,
                    detail="No possible recipes found for the given user's dietary restrictions"
                )

            return possible_recipes

@router.get("/{user_id}/pantry_id")
def get_user_pantry_id(user_id: int):
    if not user_exists(user_id):
        raise HTTPException(status_code=404, detail="User not found")
    
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT pantry_id
                FROM pantry
                WHERE user_id = %s
            """, (user_id,))

            pantry = cur.fetchone()

            if not pantry:
                raise HTTPException(
                    status_code=404,
                    detail="Pantry not found for the given user"
                )

            return pantry

@router.get("/{user_id}/wishlist_id")
def get_user_wishlist_id(user_id: int):
    if not user_exists(user_id):
        raise HTTPException(status_code=404, detail="User not found")
    
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT wishlist_id
                FROM wishlist
                WHERE user_id = %s
            """, (user_id,))

            wishlist = cur.fetchone()

            if not wishlist:
                raise HTTPException(
                    status_code=404,
                    detail="Wishlist not found for the given user"
                )

            return wishlist

@router.get("/{user_id}/pantry")
def get_user_pantry(user_id: int):
    if not user_exists(user_id):
        raise HTTPException(status_code=404, detail="User not found")

    pantry_id_response = get_user_pantry_id(user_id)
    pantry_id = pantry_id_response["pantry_id"]
    
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT i.ingredient_id, i.name, pe.quantity, pe.units
                FROM pantry_entry AS pe
                JOIN ingredient AS i 
                    ON pe.ingredient_id = i.ingredient_id
                WHERE pe.pantry_id = %s
            """, (pantry_id,))

            pantry_ingredients = cur.fetchall()

            return pantry_ingredients

@router.post("/{user_id}/pantry")
def add_pantry_ingredient(user_id: int, entry: PantryEntryCreate):
    pantry_id_response = get_user_pantry_id(user_id)
    pantry_id = pantry_id_response["pantry_id"]

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:
            try:
                cur.execute("""
                    INSERT INTO pantry_entry (pantry_id, ingredient_id, quantity)
                    VALUES (%s, %s, %s)
                    ON CONFLICT (pantry_id, ingredient_id)
                    DO UPDATE SET quantity = pantry_entry.quantity + EXCLUDED.quantity
                    RETURNING ingredient_id, quantity
                """, (pantry_id, entry.ingredient_id, entry.quantity))

                return cur.fetchone()
            except ForeignKeyViolation:
                conn.rollback()
                raise HTTPException(status_code=404, detail="Ingredient not found")

@router.delete("/{user_id}/pantry/{ingredient_id}")
def remove_pantry_ingredient(user_id: int, ingredient_id: int):
    pantry_id_response = get_user_pantry_id(user_id)
    pantry_id = pantry_id_response["pantry_id"]

    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("""
                DELETE FROM pantry_entry
                WHERE pantry_id = %s AND ingredient_id = %s
            """, (pantry_id, ingredient_id))

            if cur.rowcount == 0:
                raise HTTPException(status_code=404, detail="Ingredient not found in pantry")

            return {"message": "Ingredient removed from pantry"}

@router.get("/{user_id}/wishlist")
def get_user_wishlist(user_id: int):
    if not user_exists(user_id):
        raise HTTPException(status_code=404, detail="User not found")

    wishlist_id_response = get_user_wishlist_id(user_id)
    wishlist_id = wishlist_id_response["wishlist_id"]
    
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT r.recipe_id, r.name, r.description, r.total_time, r.servings, r.cuisine, r.difficulty, r.procedure_steps, we.quantity
                FROM wishlist_entry AS we
                JOIN recipe AS r
                    ON we.recipe_id = r.recipe_id
                WHERE we.wishlist_id = %s
            """, (wishlist_id,))

            wishlist_recipes = cur.fetchall()

            return wishlist_recipes

@router.post("/{user_id}/wishlist/{recipe_id}")
def add_wishlisted_recipe(user_id: int, recipe_id: int):
    wishlist = get_user_wishlist_id(user_id)

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:
            try:
                cur.execute("""
                    INSERT INTO wishlist_entry (wishlist_id, recipe_id, quantity)
                    VALUES (%s, %s, 1)
                    ON CONFLICT (wishlist_id, recipe_id)
                    DO UPDATE SET quantity = wishlist_entry.quantity + 1
                    RETURNING recipe_id, quantity
                """, (wishlist["wishlist_id"], recipe_id))

                return cur.fetchone()
            except ForeignKeyViolation:
                conn.rollback()
                raise HTTPException(status_code=404, detail="Recipe not found")

@router.delete("/{user_id}/wishlist/{recipe_id}")
def remove_wishlisted_recipe(user_id: int, recipe_id: int):
    if not user_exists(user_id):
        raise HTTPException(status_code=404, detail="User not found")

    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("""
                DELETE FROM wishlist_entry
                WHERE wishlist_id = (
                    SELECT wishlist_id
                    FROM wishlist
                    WHERE user_id = %s
                )
                AND recipe_id = %s
            """, (user_id, recipe_id))

            if cur.rowcount == 0:
                raise HTTPException(status_code=404, detail="Recipe not found in wishlist")

            return {"message": "Recipe removed from wishlist"}

@router.get("/{user_id}/wishlist_ingredients")
def get_user_wishlist_ingredients(user_id: int):
    if not user_exists(user_id):
        raise HTTPException(status_code=404, detail="User not found")

    wishlist_id_response = get_user_wishlist_id(user_id)
    wishlist_id = wishlist_id_response["wishlist_id"]

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT i.ingredient_id, ri.quantity, ri.unit
                FROM wishlist_entry AS we
                JOIN recipe_ingredient_requirement AS ri
                    ON we.recipe_id = ri.recipe_id
                JOIN ingredient AS i
                    ON ri.ingredient_id = i.ingredient_id
                WHERE we.wishlist_id = %s
            """, (wishlist_id,))

            wishlist_ingredients = cur.fetchall()

            if not wishlist_ingredients:
                raise HTTPException(
                    status_code=404,
                    detail="No wishlist ingredients found for the given user"
                )

            return wishlist_ingredients

@router.get("/{user_id}/shopping_list")
def get_user_shopping_list(user_id: int):
    if not user_exists(user_id):
        raise HTTPException(status_code=404, detail="User not found")

    wishlist_id_response = get_user_wishlist_id(user_id)
    wishlist_id = wishlist_id_response["wishlist_id"]

    pantry_id_response = get_user_pantry_id(user_id)
    pantry_id = pantry_id_response["pantry_id"]

    if not wishlist_id or not pantry_id:
        raise HTTPException(status_code=404, detail="Wishlist or pantry not found for the given user")

    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:
            
            cur.execute("""
                SELECT
                    i.ingredient_id,
                    i.name,
                    SUM(ri.quantity * we.quantity) - COALESCE(pe.quantity, 0) AS quantity,
                    COALESCE(pe.units, MIN(ri.units)) AS units,
                    (SUM(ri.quantity * we.quantity) - COALESCE(pe.quantity, 0))
                        * i.price AS cost

                FROM wishlist_entry we

                JOIN recipe_ingredient_requirement ri
                    ON we.recipe_id = ri.recipe_id

                JOIN ingredient i
                    ON ri.ingredient_id = i.ingredient_id

                LEFT JOIN pantry_entry pe
                    ON pe.ingredient_id = i.ingredient_id
                    AND pe.pantry_id = %s

                WHERE we.wishlist_id = %s

                GROUP BY
                    i.ingredient_id,
                    i.name,
                    pe.quantity,
                    pe.units,
                    i.price

                HAVING SUM(ri.quantity * we.quantity) - COALESCE(pe.quantity, 0) > 0

                ORDER BY i.name
            """, (wishlist_id, pantry_id))

            shopping_list_ingredients = cur.fetchall()

            return shopping_list_ingredients