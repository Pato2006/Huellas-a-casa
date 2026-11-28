const nombre = document.querySelector("#nombre_animal");

const panelFiltros = document.getElementById("panel_filtros");
const abrir_filtro = document.getElementById("abrir-filtros")
const cerrar_filtro = document.getElementById("cerrar-filtros")


function cambiar_filtro() {
    panelFiltros.classList.toggle("abierto");
}

function iniciarValidacion() {
    abrir_filtro.addEventListener("click", cambiar_filtro);
    cerrar_filtro.addEventListener("click", cambiar_filtro);
}
iniciarValidacion()