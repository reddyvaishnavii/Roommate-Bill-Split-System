import mysql.connector
import os

def get_connection():
    """
    Connects to MySQL database using environment variables for security.
    Users need to set their own password in environment or modify locally.
    """
    try:
        conn = mysql.connector.connect(
            host=os.getenv("DB_HOST", "localhost"),
            user=os.getenv("DB_USER", "root"),
            password=os.getenv("DB_PASSWORD", ""),  # Empty default, users set their own
            database=os.getenv("DB_NAME", "Billdb"),
            autocommit=True
        )
        return conn
    except mysql.connector.Error as e:
        print("❌ Database connection error:", e)
        print("💡 Tip: Set DB_PASSWORD environment variable or modify db_connect.py with your MySQL password")
        return None