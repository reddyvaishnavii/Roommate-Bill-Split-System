import mysql.connector

def get_connection():
    try:
        conn = mysql.connector.connect(
            host="localhost",
            user="root",
            password="YOUR_PASSWORD",  # use your password
            database="Billdb",       # ✅ make sure this is your DB name
            autocommit=True          # ✅ ensures data is saved automatically
        )
        return conn
    except mysql.connector.Error as e:
        print("❌ Database connection error:", e)
        return None
