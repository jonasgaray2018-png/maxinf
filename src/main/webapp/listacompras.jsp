<%@include file="header.jsp" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>

<div class="content-wrapper">
    <section class="content">
        <h1>Lista de Compras</h1>
        <button type="button" onclick="location.href = 'COMPRAS.jsp'" class="btn btn-primary">Nueva Compra</button>
    <button class="btn btn-success btn-add mt-2" onclick="window.open('reportesVista/Listado_Compras.jsp', '_blank')">
            <i class="fas fa-print"></i> IMPRIMIR
        </button>
        <table class="table">
            <thead class="">
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">Fecha</th>
                    <th scope="col">Proveedor</th>
                    <th scope="col">Total</th>
                    <th scope="col">Acciones</th>
                     
               </tr>
            </thead>
            <tbody id="resultadocompras">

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
                ¿Está seguro que desea anular la Compra?
                <input type="hidden" id="pkdelete" name="pkdelete"/>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">NO</button>
                <button type="button" id="anularventa" class="btn btn-primary" data-dismiss="modal">SI</button>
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
            data: {listar: 'mostrarventas'},
            url: 'jsp/compras.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#resultadocompras").html(response);
                //mostrartotales();
            }
        });
    }

    $("#anularventa").click(function () {
        pkd = $("#pkdelete").val();
        $.ajax({
            data: {listar: 'anularventas', pkd: pkd},
            url: 'jsp/compras.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#resultadocompras").html(response);
                mostrardetalles();
            }
        });
    });
</script>

<%@include file="footer.jsp" %>