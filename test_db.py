from db_connect import get_connection

conn = get_connection()

if conn:
    cursor = conn.cursor()
    cursor.execute("SELECT COUNT(*) FROM Roommate;")
    result = cursor.fetchone()
    print("Roommate count:", result)
    conn.close()
else:
    print("Connection failed!")
