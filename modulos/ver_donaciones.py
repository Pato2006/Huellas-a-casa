from config import CONFIG_DB
from utilidades._mysql_db import deleteDB,updateDB,insertDB,selectDB

def lista_donaciones():
    sql="""SELECT donaciones.id AS donacion_id, donaciones.monto AS monto, donaciones.estado AS estado, 
        donaciones.ruta_comp AS comprobante, usuarios.nombre, usuarios.apellido, usuarios.ruta_img as ruta_img
        FROM donaciones
        INNER JOIN usuarios ON donaciones.usuario_id=usuarios.id
        ORDER BY donaciones.id DESC"""
    return selectDB(CONFIG_DB,sql,dictionary=True)

def ver_donacion(donacion_id):
    sql="""SELECT donaciones.id, donaciones.mensaje AS mensaje, donaciones.ruta_comp AS comprobante, 
        usuarios.nombre, usuarios.apellido 
        FROM donaciones
        INNER JOIN usuarios ON donaciones.usuario_id=usuarios.id
        WHERE donaciones.id=%s"""
    return selectDB(CONFIG_DB,sql,(donacion_id,), dictionary=True)

def cambiar_estado_donaciones(donacion_id, estado):
    sql = "UPDATE donaciones SET estado = %s WHERE id = %s"
    return updateDB(CONFIG_DB, sql, (estado, donacion_id))

def lista_donaciones_usuario(usuario_id):
    sql="""SELECT donaciones.id AS donacion_id, donaciones.monto AS monto, donaciones.estado AS estado
        FROM donaciones
        WHERE donaciones.usuario_id=%s
        ORDER BY donaciones.id DESC"""
    return selectDB(CONFIG_DB,sql,(usuario_id,),dictionary=True)

def ver_donacion_usuario(donacion_id, usuario_id):
    sql="""SELECT donaciones.id, donaciones.mensaje AS mensaje, donaciones.ruta_comp AS comprobante,
        donaciones.estado AS estado, usuarios.nombre, usuarios.apellido
        FROM donaciones
        INNER JOIN usuarios ON donaciones.usuario_id=usuarios.id
        WHERE donaciones.id=%s AND donaciones.usuario_id=%s"""
    return selectDB(CONFIG_DB,sql,(donacion_id,usuario_id),dictionary=True)

def validar_datos_donacion(datos):
    datos_validos = True
    mensaje = ""

    try:
        monto = float(datos.get("monto", ""))
    except ValueError:
        monto = 0

    if monto <= 0:
        datos_validos = False
        mensaje = "Ingrese un monto válido."
    elif "comprobante" not in datos:
        datos_validos = False
        mensaje = "Adjunte el comprobante."

    return datos_validos, mensaje


def crear_donacion(usuario_id, datos):
    exito = False
    error = ""
    datos_validos, mensaje_validacion = validar_datos_donacion(datos)

    if not datos_validos:
        error = mensaje_validacion
    else:
        sql = """
            INSERT INTO donaciones (usuario_id, monto, mensaje, ruta_comp, estado)
            VALUES (%s, %s, %s, %s, %s)
        """
        valores = (
            usuario_id,
            datos["monto"],
            datos.get("mensaje", "").strip(),
            datos["comprobante"],
            "No recibido",
        )
        filas_insertadas = insertDB(CONFIG_DB, sql, valores)

        if filas_insertadas is None:
            error = "No se pudo guardar la donación."
        else:
            exito = True

    return exito, error

