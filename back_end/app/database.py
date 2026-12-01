import psycopg

def get_connection():
    return psycopg.connect(
        dbname="recipe_app",
        host="localhost"
    )