import mysql.connector
import time
import sys

config = {
    'host': '127.0.0.1',
    'port': 3306,
    'user': 'root',
    'password': '',
    'database': 'data_pachira_motor'
}

columns_to_add = [
    ("name", "VARCHAR(255) NULL AFTER user_id"),
    ("phone", "VARCHAR(20) NULL AFTER name"),
    ("email", "VARCHAR(255) NULL AFTER phone"),
    ("booking_date", "DATE NULL AFTER email"),
    ("booking_time", "TIME NULL AFTER booking_date"),
    ("pickup_date", "DATE NULL AFTER booking_time"),
    ("pickup_time", "TIME NULL AFTER pickup_date"),
    ("notes", "TEXT NULL AFTER pickup_time"),
    ("status", "ENUM('Menunggu Konfirmasi','Dikonfirmasi','Dibatalkan') DEFAULT 'Menunggu Konfirmasi' AFTER notes"),
    ("expires_at", "TIMESTAMP NULL AFTER status"),
]

max_retries = 5
retry_count = 0

while retry_count < max_retries:
    try:
        conn = mysql.connector.connect(**config)
        cursor = conn.cursor()

        for column_name, column_def in columns_to_add:
            cursor.execute("""
                SELECT COLUMN_NAME
                FROM INFORMATION_SCHEMA.COLUMNS
                WHERE TABLE_SCHEMA=%s AND TABLE_NAME='bookings' AND COLUMN_NAME=%s
            """, (config['database'], column_name))

            if cursor.fetchone() is None:
                print(f"Adding '{column_name}' column to bookings table...")
                cursor.execute(f"ALTER TABLE bookings ADD COLUMN {column_name} {column_def}")
                conn.commit()
                print(f"✓ Column '{column_name}' added successfully!")
            else:
                print(f"✓ Column '{column_name}' already exists")

        cursor.close()
        conn.close()
        sys.exit(0)

    except mysql.connector.Error as err:
        retry_count += 1
        if retry_count < max_retries:
            print(f"Connection attempt {retry_count} failed: {err}")
            print("Retrying in 3 seconds...")
            time.sleep(3)
        else:
            print(f"Error after {max_retries} attempts: {err}")
            sys.exit(1)
    except Exception as e:
        print(f"Unexpected error: {e}")
        sys.exit(1)
