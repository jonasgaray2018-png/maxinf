<%@include file="header.jsp" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>

<div class="content-wrapper">
    <section class="content">
        <h1>Ajustes de Inventario</h1>
        <button type="button" onclick="location.href = 'INVENTARIO.jsp'" class="btn btn-primary">Nuevo</button>
    <button class="btn btn-success btn-add mt-2" onclick="window.open('reportesVista/Listado_Ventas.jsp', '_blank')">
            <i class="fas fa-print"></i> IMPRIMIR
        </button>
        <table class="table">
            <thead class="">
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">MOTIVO</th>
                    <th scope="col">FECHA</th>
                    <th scope="col">USUARIO</th>
                    <th scope="col">Acciones</th>
                     
               </tr>
            </thead>
            <tbody id="resultadoinventario">

            </tbody>
        </table>



    </section>
</div>

</div>

<!-- Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Anular Ventas</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                ¿Está seguro que desea anular la Venta?
                <input type="hidden" id="pkdelete" name="pkdelete"/>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">NO</button>
                <button type="button" id="anularinventario" class="btn btn-primary" data-dismiss="modal">SI</button>
            </div>
        </div>
    </div>
</div>
<script>
    $(document).ready(function () {

        mostrardetalles();
    });
    function mostrardetalles() {
        $.ajax({
            data: {listar: 'mostrarinventario'},
            url: 'jsp/inventario.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#resultadoinventario").html(response);
                //mostrartotales();
            }
        });
    }

    $("#anularinventario").click(function () {
        pkd = $("#pkdelete").val();
        $.ajax({
            data: {listar: 'anularinventarios', pkd: pkd},
            url: 'jsp/inventario.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#resultadoinventario").html(response);
                mostrardetalles();
            }
        });
    });
</script>

<%@include file="footer.jsp" %>