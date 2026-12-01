from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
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
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT user_id, password_hash
                FROM users
                WHERE user_id = %s
            """, (credentials.user_id,))

            user = cur.fetchone()

            if user is None:
                raise HTTPException(
                    status_code=404,
                    detail="User not found"
                )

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
                    status_code=409,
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
                SELECT d.dietary_id
                FROM dietary_restrictions d
                JOIN user_dietary_restrictions ud
                    ON d.dietary_id = ud.dietary_id
                WHERE ud.user_id = %s
            """, (user_id,))

            dietary_restrictions = cur.fetchall()

            if not dietary_restrictions:
                raise HTTPException(
                    status_code=404,
                    detail="Dietary restrictions not found for the given user"
                )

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

@router.get("/{user_id}/possible_recipes_dietary_restrictions")
def get_possible_recipes_dietary_restrictions(user_id: int):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:
            cur.execute(
                "SELECT 1 FROM users WHERE user_id = %s",
                (user_id,)
            )
            if cur.fetchone() is None:
                raise HTTPException(status_code=404, detail="User not found")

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