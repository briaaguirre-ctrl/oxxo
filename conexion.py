import mysql.connector
from mysql.connector import Error


def conectar():
    try:
        conexion = mysql.connector.connect(
            host="localhost",
            user="root",
            password="",
            database="oxxo",
            port=3306
        )

        if conexion.is_connected():
            print("¡Conexión exitosa con la base de datos OXXO!")
            return conexion

    except Error as error:
        print("Error al conectar con MySQL:", error)

    return None


if __name__ == "__main__":
    conexion = conectar()

    if conexion:
        conexion.close()
        print("Conexión cerrada correctamente.")