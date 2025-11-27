<!-- Footer -->
<footer class="sticky-footer bg-white">
    <div class="container my-auto">
        <div class="copyright text-center my-auto">
            <span>Copyright &copy; Jonas Garay software 2024</span>
        </div>
    </div>
</footer>
<!-- End of Footer -->

</div>
<!-- End of Content Wrapper -->

</div>
<!-- End of Page Wrapper -->

<!-- Scroll to Top Button-->
<a class="scroll-to-top rounded" href="#page-top">
    <i class="fas fa-angle-up"></i>
</a>

<!-- Logout Modal-->
<div class="modal fade" id="logoutModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
     aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Listo para salir?</h5>
                <button class="close" type="button" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">×</span>
                </button>
            </div>
            <div class="modal-body">Seleccione "Cerrar sesión" a continuación si está listo para finalizar su sesión actual.</div>
            <div class="modal-footer">
                <button class="btn btn-secondary" type="button" data-dismiss="modal">Cancelar</button>
                <a class="btn btn-primary" id="btnLogout">cerrar sesión</a>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap core JavaScript-->
<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.bundle.min.js"></script>
<script src="js/jquery.easing.min.js"></script>
<script src="js/sb-admin-2.min.js"></script>
<script src="js/Chart.min.js"></script>
<script src="js/chart-area-demo.js"></script>
<script src="js/chart-pie-demo.js"></script>

<script>
    $(document).ready(function () {

        verificarSesion();
        rellenardatosp();
        $(window).on('pageshow', function (event) {
            if (event.originalEvent.persisted) {
                verificarSesion(); // Volver a verificar la sesión si la página proviene del caché
            }
        });
        $("#btnLogout").on('click', function () {
            logout();
        });
    });

    function verificarSesion() {
        $.ajax({
            data: {action: 'checkSession'},
            url: 'jsp/login.jsp',
            type: 'POST',
            success: function (response) {
                response = response.trim();
                if (response === "inactive") {
                    alert("Su sesión ha expirado. Por favor, inicie sesión nuevamente.");
                    window.location.href = "index.jsp";
                } else {

                }

            },
            error: function () {
                alert("Error al verificar la sesión.");
            }
        });
    }
    function logout() {
        $.ajax({
            data: {action: 'logout'},
            url: 'jsp/login.jsp',
            type: 'POST',
            success: function (response) {
                response = response.trim();
                if (response === "success") {
                    window.location.href = "index.jsp";
                } else {
                    alert("Error al cerrar sesión.");
                }
            },
            error: function () {
                alert("Error al procesar la solicitud.");
            }
        });
    }

    function toggleFiltroPersona(habilitar) {
        const personaFiltroDiv = document.getElementById('personaFiltroDiv');
        const tipoFecha = document.getElementById('tipoFecha');

        personaFiltroDiv.style.display = habilitar ? 'block' : 'none';

        // Si se selecciona filtrar por persona, establecer el tipo de fecha en "Fecha de Inicio"
        if (habilitar) {
            tipoFecha.value = 'inicio'; // Establecer tipoFecha a "inicio" por defecto
        }
    }

    // Función para enviar los datos mediante AJAX y abrir el reporte
    function enviarDatosReporte() {
        const fechaInicio = document.getElementById('sinicio').value;
        const fechaFinal = document.getElementById('sfin').value;
        const filtrarPorPersona = document.getElementById('filtroPersonaCheckbox').checked;
        const persona = document.getElementById('per').value;
        
        let url = 'reportesVista/Informe_VentasF.jsp?fechaini=' + encodeURIComponent(fechaInicio) +
                '&fechafi=' + encodeURIComponent(fechaFinal);

        if (filtrarPorPersona) {
            url += '&filtrarPersona=true&persona=' + encodeURIComponent(persona);
        }
        
        window.open(url, '_blank');
        resetFormulario();
    }
    function rellenardatosp() {
        $.ajax({
            data: {listar: 'listar'},
            url: 'jsp/informes.jsp',
            type: 'POST',
            success: function (response) {
                $("#resultadop tbody").html(response);
            }
        });
    }
    function rellenarjsp(a, b, c) {
        $("#per").val(a);
        $("#nper").val(b);

    }
    function resetFormulario() {
        $("#per").val("");
        $("#nper").val("");
        $("#tipoFecha").val("");
        $("#sinicio").val("");
        $("#sfin").val("");
        document.getElementById("filtroPersonaCheckbox").checked = false;
        toggleFiltroPersona(false);
    }
</script>
</body>

</html>