const PATRON_CORREO = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const PATRON_TELEFONO = /^\d{2}-\d{4}-\d{4}$/;
const nombre = document.querySelector("#nombre");
const apellido = document.querySelector("#apellido");
const correo = document.querySelector("#correo");
const fechaNacimiento = document.querySelector("#fecha-nacimiento");
const telefono = document.querySelector("#telefono");
const errorNombre = document.querySelector("#error-nombre");
const errorApellido = document.querySelector("#error-apellido");
const errorCorreo = document.querySelector("#error-correo");
const errorFecha = document.querySelector("#error-fecha-nacimiento");
const errorTelefono = document.querySelector("#error-telefono");
const mensajeFormulario = document.querySelector("#mensaje-formulario");
const foto = document.querySelector("#foto");
const errorFoto = document.querySelector("#error-foto");

const borrarCuenta = document.querySelector("#borrar_cuenta");

// 1. Valida que el nombre tenga al menos tres caracteres.
function validarNombre() {
    const nombreLimpio = nombre.value.trim();
    let esValido = false;

    if (nombreLimpio.length >= 3) {
        nombre.classList.remove("invalido");
        errorNombre.textContent = "";
        esValido = true;
    } else {
        nombre.classList.add("invalido");
        errorNombre.textContent = "Ingresar al menos 3 caracteres.";
    }

    return esValido;
}
function validarApellido() {
    const apellidoLimpio = apellido.value.trim();
    let esValido = false;

    if (apellidoLimpio.length >= 3) {
        apellido.classList.remove("invalido");
        errorApellido.textContent = "";
        esValido = true;
    } else {
        apellido.classList.add("invalido");
        errorApellido.textContent = "Ingresar al menos 3 caracteres.";
    }

    return esValido;
}
function validarTelefono() {

	const telefonoLimpio = telefono.value.trim();
	const telefonoValido = PATRON_TELEFONO.test(telefonoLimpio);
    let esValido = false;

	if (telefonoValido) {
		telefono.classList.remove("invalido");
		errorTelefono.textContent = "";
		esValido = true;
	} else {
		telefono.classList.add("invalido");
		errorTelefono.textContent = "Formato esperado: 11-1234-5678.";
	}
    return esValido;
}

function validarCorreo(){
    let esValido = false;
	const correoLimpio = correo.value.trim();
	const correoValido = PATRON_CORREO.test(correoLimpio);

	if (correoValido) {
		correo.classList.remove("invalido");
		errorCorreo.textContent = "";
        esValido = true;
	} else {
		correo.classList.add("invalido");
		errorCorreo.textContent = "Ingresar un correo valido.";
	}
    return esValido;
}
// Valida que la persona tenga al menos 18 años cumplidos.
function validarFecha() {
	const valor = fechaNacimiento.value; // formato "AAAA-MM-DD"
	let edadValida = false;
	let esValido = false;

	if (valor !== "") {
		const [anio, mes, dia] = valor.split("-").map(Number);
		const hoy = new Date();

		let edad = hoy.getFullYear() - anio;
		const todaviaNoCumplio =
			(hoy.getMonth() + 1) < mes ||
			((hoy.getMonth() + 1) === mes && hoy.getDate() < dia);
		if (todaviaNoCumplio) {
			edad--;
		}

		// anio > 1900 evita fechas absurdas mientras se escribe el año
		edadValida = anio > 1900 && edad >= 18;
	}

	if (edadValida) {
		fechaNacimiento.classList.remove("invalido");
		errorFecha.textContent = "";
		esValido = true;
	} else {
		fechaNacimiento.classList.add("invalido");
		errorFecha.textContent = "Tenés que tener al menos 18 años.";
	}

	return esValido;
}

function validarFoto() {
	const archivo = foto.files[0];
	let esValido = false;

	if (!archivo) {
		// Sin foto: es opcional, así que es válido y se limpia el mensaje
		errorFoto.classList.remove("invalido", "valido");
		errorFoto.textContent = "";
		esValido = true;
	} else if (archivo.type.startsWith("image/")) {
		errorFoto.classList.remove("invalido");
		errorFoto.classList.add("valido");
		errorFoto.textContent = "Foto seleccionada: " + archivo.name;
		esValido = true;
	} else {
		errorFoto.classList.add("invalido");
		errorFoto.classList.remove("valido");
		errorFoto.textContent = "Por favor, selecciona un archivo de imagen.";
	}

	return esValido;
}

function borrarCuentaConfirmacion(evento) {
    if (!confirm('¿Seguro que querés borrar tu cuenta? Esta acción no se puede deshacer.')) {
        evento.preventDefault();
    }
}

// 4. submit activa la validación; solo se cancela si hay errores o no hay servidor.
function validarFormulario(evento) {
	
	const correoValido = validarCorreo();
    const nombreValido = validarNombre();
    const fechaValida = validarFecha();
    const apellidoValido = validarApellido();
    const telefonoValido = validarTelefono();
	const fotoValida = validarFoto();


	if (correoValido && nombreValido && fechaValida && apellidoValido && telefonoValido && fotoValida) {
		mensajeFormulario.classList.add("valido");
		mensajeFormulario.textContent = "Datos válidos. Perfil modificado correctamente.";
		
	} else {
		// Si hay errores, siempre se cancela el envío para poder corregirlos.
		mensajeFormulario.classList.remove("valido");
		mensajeFormulario.textContent = "Revisar los campos marcados antes de continuar.";
		evento.preventDefault(); // Evita que el formulario se envíe si hay errores.
	}
}


// input vuelve a validar el campo mientras se escribe.
function iniciarValidacion() {
	
	nombre.addEventListener("input", validarNombre);
	apellido.addEventListener("input", validarApellido);
	correo.addEventListener("input", validarCorreo);
	telefono.addEventListener("input", validarTelefono);
	fechaNacimiento.addEventListener("input", validarFecha);
	document.querySelector("#perfil-mod").addEventListener("submit", validarFormulario);	
	foto.addEventListener("change", validarFoto);

	borrarCuenta.addEventListener("click", borrarCuentaConfirmacion);
}
iniciarValidacion();