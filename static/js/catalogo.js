const nombre = document.querySelector("#nombre_animal");
const formulario = document.querySelector("#formulario");
const contenedorResultado = document.querySelector("#lateral_catalogo");

const panelFiltros = document.getElementById("panel_filtros");
const abrir_filtro = document.getElementById("abrir-filtros");
const cerrar_filtro = document.getElementById("cerrar-filtros");
const limpiar = document.getElementById("limpiar")

const labelsTipo = document.querySelectorAll("#grupo-tipo .catalogo-boton");
const radiosTipo = document.querySelectorAll("#grupo-tipo input");
const labelsEdad = document.querySelectorAll("#grupo-edad .catalogo-boton");
const radiosEdad = document.querySelectorAll("#grupo-edad input");
const labelsPeso = document.querySelectorAll("#grupo-peso .catalogo-boton");
const radiosPeso = document.querySelectorAll("#grupo-peso input");
const labelsGenero = document.querySelectorAll("#grupo-genero .catalogo-boton");
const radiosGenero = document.querySelectorAll("#grupo-genero input");
const labelsCastrado = document.querySelectorAll("#grupo-castrado .catalogo-boton");
const radiosCastrado = document.querySelectorAll("#grupo-castrado input");
const labelsTotales = document.querySelectorAll(".catalogo-boton");

function cambiar_filtro() {
    panelFiltros.classList.toggle("abierto");
}

function presionarTipo() { presionado(labelsTipo, radiosTipo); }
function presionarEdad() { presionado(labelsEdad, radiosEdad); }
function presionarPeso() { presionado(labelsPeso, radiosPeso); }
function presionarGenero() { presionado(labelsGenero, radiosGenero); }
function presionarCastrado() { presionado(labelsCastrado, radiosCastrado); }


function presionado(labels, radios) {
    for (let i = 0; i < labels.length; i++) {
        if (radios[i].checked === true) {
            labels[i].classList.add("catalogo-boton-activo");
        } else {
            labels[i].classList.remove("catalogo-boton-activo");
        }
    }
}

function borrar_estilos() {
    for (let i = 0; i < labelsTotales.length; i++) {
        labelsTotales[i].classList.remove("catalogo-boton-activo");
    }
}

async function subir_formulario(evento) {
    let datosFormulario;
    let respuesta;
    let html;

    evento.preventDefault();
    datosFormulario = new FormData(formulario);

    try {
        respuesta = await fetch(formulario.action, {
            method: "POST",
            body: datosFormulario,
        });

        if (!respuesta.ok) {
            throw new Error("No se pudo enviar el formulario.");
        }

        html = await respuesta.text();
        contenedorResultado.innerHTML = html;
    } catch (error) {
        contenedorResultado.innerHTML = "<p>No se pudo enviar el formulario.</p>";
        console.log(error);
    }
}

function iniciarValidacion() {
    abrir_filtro.addEventListener("click", cambiar_filtro);
    cerrar_filtro.addEventListener("click", cambiar_filtro);

    document.querySelector("#grupo-tipo").addEventListener("change", presionarTipo);
    document.querySelector("#grupo-edad").addEventListener("change", presionarEdad);
    document.querySelector("#grupo-peso").addEventListener("change", presionarPeso);
    document.querySelector("#grupo-genero").addEventListener("change", presionarGenero);
    document.querySelector("#grupo-castrado").addEventListener("change", presionarCastrado);

    formulario.addEventListener("submit", subir_formulario);

    limpiar.addEventListener("click", borrar_estilos);
}

iniciarValidacion();