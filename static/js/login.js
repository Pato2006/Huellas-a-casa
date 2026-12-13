const PATRON_CORREO = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const PATRON_CONTRASEÑA = /^(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}$/;


const correo = document.querySelector("#correo");
const contraseña = document.querySelector("#contraseña");
const errorCorreo = document.querySelector("#error-correo");
const errorContraseña= document.querySelector("#error-contraseña");
const mensajeFormulario = document.querySelector("#mensaje-formulario");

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
function validarContraseña(){
    let esValido = false;
	const contraseñaLimpio = contraseña.value.trim();
	const contraseñaValido = PATRON_CONTRASEÑA.test(contraseñaLimpio);

	if (contraseñaValido) {
		contraseña.classList.remove("invalido");
		errorContraseña.textContent = "";
        esValido = true;
	} else {
		contraseña.classList.add("invalido");
		errorContraseña.textContent = "Contraseña invalida.";
	}
    return esValido;
}

function validarFormulario(evento) {
	const contraseñaValida = validarContraseña();
	const correoValido = validarCorreo();

	if (contraseñaValida && correoValido) {
		mensajeFormulario.classList.add("valido");
		mensajeFormulario.textContent = "Datos válidos. Sesión iniciada";
        
	} else {
		mensajeFormulario.classList.remove("valido");
		mensajeFormulario.textContent = "Revisar los campos marcados antes de continuar.";
		evento.preventDefault();
	}
}

function iniciarValidacion() {
	correo.addEventListener("input", validarCorreo);
	contraseña.addEventListener("input", validarContraseña);
	document.querySelector("#login").addEventListener("submit", validarFormulario);
}

iniciarValidacion();