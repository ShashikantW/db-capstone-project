"""
Little Lemon Database Capstone - Python Client
Connects to LittleLemonDB via mysql-connector-python and tests all 5 stored procedures.
"""
import mysql.connector as connector

DB_CONFIG = {
    "user": "root",
    "password": "YOUR_PASSWORD",
    "host": "localhost",
    "port": 3306,
    "database": "LittleLemonDB",
}


def run_capstone_client():
    conn = connector.connect(**DB_CONFIG)
    cursor = conn.cursor()
    print("Connected to LittleLemonDB successfully.\n")

    try:
        # 1. Show all tables
        cursor.execute("SHOW TABLES;")
        print("Tables in LittleLemonDB:", [row[0] for row in cursor.fetchall()])

        # 2. Call GetMaxQuantity()
        print("\n--- GetMaxQuantity() ---")
        cursor.callproc("GetMaxQuantity")
        for res in cursor.stored_results():
            print(res.fetchall())

        # 3. Call ManageBooking()
        print("\n--- ManageBooking('2022-10-10', 5) ---")
        cursor.callproc("ManageBooking", ["2022-10-10", 5])
        for res in cursor.stored_results():
            print(res.fetchall())

        # 4. Call AddBooking()
        print("\n--- AddBooking(99, '72-055-7985', '2022-12-30', 4) ---")
        cursor.callproc("AddBooking", [99, "72-055-7985", "2022-12-30", 4])
        for res in cursor.stored_results():
            print(res.fetchall())
        conn.commit()

        # 5. Call UpdateBooking()
        print("\n--- UpdateBooking(99, '2022-12-31') ---")
        cursor.callproc("UpdateBooking", [99, "2022-12-31"])
        for res in cursor.stored_results():
            print(res.fetchall())
        conn.commit()

        # 6. Call CancelBooking()
        print("\n--- CancelBooking(99) ---")
        cursor.callproc("CancelBooking", [99])
        for res in cursor.stored_results():
            print(res.fetchall())
        conn.commit()

    finally:
        cursor.close()
        conn.close()
        print("\nDatabase connection closed.")


if __name__ == "__main__":
    run_capstone_client()
