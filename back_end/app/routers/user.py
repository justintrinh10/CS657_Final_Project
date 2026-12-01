from fastapi import APIRouter, HTTPException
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

@router.get("/password_match/{user_id}/{password}")
def password_match(user_id: int, password: str):
    with get_connection() as conn:
        with conn.cursor(row_factory=dict_row) as cur:

            cur.execute("""
                SELECT user_id, password
                FROM users
                WHERE user_id = %s
            """, (user_id,))

            user = cur.fetchone()

            if user is None:
                raise HTTPException(
                    status_code=404,
                    detail="User not found"
                )

            if user['password'] != password:
                raise HTTPException(
                    status_code=401,
                    detail="Password does not match"
                )

            return user

class UserCreate():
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

            except Exception:
                conn.rollback()
                raise HTTPException(
                    status_code=409,
                    detail="Username or email already exists"
                )