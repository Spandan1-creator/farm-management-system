from flask import Flask, render_template
from db import get_db_connection

app=Flask(__name__)

@app.route('/')
def home():
    
    connection = None
    cursor = None

    try:
        # Connects MYSQL
        connection = get_db_connection()

        #Creates dictionary cursor
        cursor = connection.cursor(dictionary=True)

        #Retrieves all crops
        cursor.execute("SELECT * FROM crops")

        #Gets all crop records
        crops = cursor.fetchall()

        #Sends records to HTML page
        return render_template('dashboard.html', crops=crops)

    except Exception as e:
        return f"An error occurred: {str(e)}"
    finally:
        #Close cursor and connection
        if cursor:
            cursor.close()
        if connection:
            connection.close()


if __name__ == '__main__':
    app.run(debug=True)