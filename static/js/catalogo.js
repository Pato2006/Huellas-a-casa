const nombre = document.querySelector("#nombre_animal");
const labels = document.querySelectorAll(".catalogo-boton");

const panelFiltros = document.getElementById("panel_filtros");
const abrir_filtro = document.getElementById("abrir-filtros")
const cerrar_filtro = document.getElementById("cerrar-filtros")


function cambiar_filtro() {
    panelFiltros.classList.toggle("abierto");
}

function presionado() {
    for (let i = 0; i < labels.length; i++) {
        const radio = labels[i].querySelector("input");
        if (radio.checked) {
            labels[i].classList.add("catalogo-boton-activo");
        } else {
            labels[i].classList.remove("catalogo-boton-activo");
        }
    }
}

function iniciarValidacion() {
    abrir_filtro.addEventListener("click", cambiar_filtro);
    cerrar_filtro.addEventListener("click", cambiar_filtro);
    for (i = 0; i < labels.length; i++) {
        labels[i].addEventListener("change", presionado)
    }
}

iniciarValidacion()