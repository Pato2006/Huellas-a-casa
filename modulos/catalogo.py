from flask import redirect

from config import CONFIG_DB
from utilidades._mysql_db import deleteDB, insertDB, selectDB, updateDB
from utilidades.file_utils import uploadFile

def listas_animales():
    sql = "SELECT id,nombre,ruta_img FROM mascotas"
    consultas = selectDB(
        CONFIG_DB,
        sql,
        dictionary=True,
    )
    return consultas

def ver_animal_individual(id, id_usuario):
    if id_usuario == 0:
        sql = """SELECT * FROM mascotas 
                WHERE mascotas.id = %s
        """
        valores = (id,)
    else:
        sql = """SELECT mascotas.*, formularios.estado AS estado 
                FROM mascotas 
                LEFT JOIN formularios 
                ON mascotas.id = formularios.mascota_id
                AND formularios.usuario_id = %s
                WHERE mascotas.id = %s
                ORDER BY formularios.id DESC
        """
        valores = (id_usuario, id)

    consultas = selectDB(
        CONFIG_DB,
        sql,
        valores,
        dictionary=True,
    )
    return consultas

def ver_animal(id):
    sql = """SELECT * FROM mascotas 
            WHERE mascotas.id = %s
    """

    consultas = selectDB(
        CONFIG_DB,
        sql,
        (id,),
        dictionary=True,
    )
    return consultas

def borrar_animal(id):
    sql = "DELETE FROM mascotas WHERE id = %s"
    valores = (id,)
    consultas = deleteDB(
        CONFIG_DB,
        sql,
        valores    
    )
    retorno = False
    error = ""
    
    if consultas == 1:
        retorno = True
    else:
        error = "No se pudo eliminar el animal solicitado."
    return retorno,error

def cargar_animal_nuevo(datos):
    resultado = False
    mensaje = ""
    sql = """
        INSERT INTO mascotas (
            nombre, edad, peso, personalidad, descripcion,
            castrado, tipo, genero, ruta_img
        )
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
    """
    
    if datos["castrado"] == "si":
        castrado = 1
    else:
        castrado = 0
        
    valores = (
        datos["nombre"],
        datos["edad"],
        datos["peso"],
        datos["personalidad"],
        datos["descripcion"],
        castrado,
        datos["tipo"],
        datos["genero"],
        datos["foto"]
    )

    consultas = insertDB(CONFIG_DB, sql, valores)

    if consultas == 1:
        resultado = True
    else:
        mensaje = "No se pudo cargar el animal satisfactoriamente"
    return resultado, mensaje

def filtros_mascotas(filtros):

    sql = """
        SELECT id, nombre, ruta_img
        FROM mascotas
        WHERE 1=1
    """

    valores = []

    if filtros.get("nombre"):
        sql += " AND nombre LIKE %s"
        valores.append("%" + filtros["nombre"] + "%")

    if filtros.get("tipo"):
        sql += " AND tipo = %s"
        valores.append(filtros["tipo"])

    if filtros.get("peso"):
        if filtros["peso"] == "5":
            sql += " AND peso <= %s"
        elif filtros["peso"] == "8":
            sql += " AND peso > 5 AND peso <= %s"
        elif filtros["peso"] == "10":
            sql += " AND peso > %s"
        valores.append(filtros["peso"])

    if filtros.get("edad"):
        if filtros["edad"] == "0":
            sql += " AND edad >= %s AND edad <= 4"
        elif filtros["edad"] == "4":
            sql += " AND edad > %s AND edad <= 8"
        elif filtros["edad"] == "8":
            sql += " AND edad > %s"
        valores.append(filtros["edad"])

    if filtros.get("genero"):
        sql += " AND genero = %s"
        valores.append(filtros["genero"])

    if filtros.get("castrado"):
        sql += " AND castrado = %s"
        if filtros["castrado"] == "si":
            valores.append(1)
        else:
            valores.append(0)

    consultas = selectDB(
        CONFIG_DB,
        sql,
        valores,
        dictionary=True
    )

    return consultas

def modificar_animal(id, datos):
    resultado = False
    mensaje = ""

    if datos["castrado"] == "si":
        castrado = 1
    else:
        castrado = 0

    # Si no se subió una foto nueva, conservamos la anterior.
    if not datos.get("foto"):
        animal = ver_animal(id)

        if not animal:
            return False, "No se encontró el animal."

        foto = animal[0]["ruta_img"]
    else:
        foto = datos["foto"]

    sql = """
        UPDATE mascotas
        SET nombre = %s, edad = %s, peso = %s, personalidad = %s,
            descripcion = %s, castrado = %s, tipo = %s, genero = %s,
            ruta_img = %s
        WHERE id = %s
    """
    
    valores = (
        datos["nombre"],
        datos["edad"],
        datos["peso"],
        datos["personalidad"],
        datos["descripcion"],
        castrado,
        datos["tipo"],
        datos["genero"],
        foto,
        id
    )

    consultas = updateDB(CONFIG_DB, sql, valores)

    if consultas == 1:
        resultado = True
    else:
        mensaje = "No se pudo actualizar el animal satisfactoriamente"

    return resultado, mensaje
