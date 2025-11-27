<%@include file="header.jsp" %>
<tr>
<div class="container">
    <div class="row">
        <div class="col-md-6">
            <form id="form">
                <h4>Formulario de Clientes</h4>
                <input type="hidden" id="listar" name="listar" value="cargar">
                <input type="hidden" id="pkid" name="pkid">
                <input type="hidden" name="listar" value="cargar">
                <div class="form-group">
                    <label for="nombre">Nombre:</label>
                    <input type="text" class="form-control" id="nombre" name="nombre" required tabindex="1">
                </div>
                <div class="form-group">
                    <label for="nombre">Ci:</label>
                    <input type="text" class="form-control" id="ci" name="ci" required tabindex="2">
                </div>
                <div class="form-group">
                    <label for="nombre">Contacto:</label>
                    <input type="text" class="form-control" id="contacto" name="contacto" required tabindex="3">
                </div>
                <div class="form-group">
                    <label for="nombre">Dirección:</label>
                    <input type="text" class="form-control" id="direccion" name="direccion" required tabindex="4">
                </div>
                <button type="button" id="boton" class="btn btn-primary" tabindex="2">Guardar</button>
                <button type="button" class="btn btn-secondary" id="btn-cancelar">Cancelar</button>
            </form>
            <div id="mensaje"></div>
        </div>
        <div class="col-md-6">
            <h4>Listados de Clientes</h4>
            <button class="btn btn-success btn-add" onclick="window.open('reportesVista/ListaClientes.jsp', '_blank')">
                            <i class="fas fa-print"></i> IMPRIMIR
                        </button>
            <br>
            <div class="input-group" style="width: 463px;">
                <input type="text" class="form-control" placeholder="Buscar por nombre de clientes" id="buscador" name="buscador">
            </div>
            <br>
            <table class="table" id="resultado">
                <thead>
                    <tr>
                        <th>Id</th>
                        <th>Nombre</th>
                        <th>Ci</th>
                        <th>Contacto</th>
                        <th>Dirección</th>
                        <th>Acción</th>
                    </tr>
                </thead>
                <tbody>

                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="modal-title fs-5" id="exampleModalLabel">Eliminar Datos</h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <input type="hidden" id="listar-edit" name="listar-edit" value="eliminar"/>
                <input type="hidden" id="idedit" name="idedit"/>
                ¿Estás seguro de que deseas eliminar el registro?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">No</button>
                <button type="button" class="btn btn-primary" id="btn-eliminar" data-bs-dismiss="modal">Sí</button>
            </div>
        </div>
    </div>
</div>

<script>
    $(document).ready(function () {
        rellenardatos();

        // Mover foco al siguiente campo al presionar Enter
        $('#form input, #form select').on('keypress', function (e) {
            if (e.keyCode == 13) {
                var tabindex = $(this).attr('tabindex');
                tabindex++;
                $('[tabindex=' + tabindex + ']').focus();
                return false;
            }
        });
    });

    function rellenardatos() {
        $.ajax({
            data: {listar: 'listar'},
            url: 'jsp/clientes.jsp',
            type: 'post',
            success: function (response) {
                $("#resultado tbody").html(response);
            }
        });
    }

    $("#boton").on('click', function () {
        // Validar el formulario antes de enviarlo
        if ($("#form")[0].checkValidity()) {
            var formdata = $("#form").serialize();
            $.ajax({
                data: formdata,
                url: 'jsp/clientes.jsp',
                type: 'post',
                success: function (response) {
                    $("#mensaje").html(response);
                    rellenardatos();
                    $("#form")[0].reset(); // Limpiar el formulario
                    $("#listar").val("cargar"); // Resetear el valor a "cargar"
                    setTimeout(function () {
                        $("#mensaje").html(""); // Limpiar el mensaje después de un tiempo
                    }, 2000);
                }
            });
        } else {
            // Mostrar mensaje de error si el formulario no es válido
            $("#mensaje").html("<div class='alert alert-danger'>Por favor, complete todos los campos obligatorios.</div>");
            setTimeout(function () {
                        $("#mensaje").html(""); // Limpiar el mensaje después de un tiempo
                    }, 2000);
        }
    });

    $("#btn-eliminar").on('click', function () {
        var cangrejo = $("#listar-edit").val();
        var pk = $("#idedit").val();
        $.ajax({
            data: {listar: cangrejo, pk: pk},
            url: 'jsp/clientes.jsp',
            type: 'post',
            success: function (response) {
                $("#mensaje").html(response);
                rellenardatos();
                setTimeout(function () {
                    $("#mensaje").html(""); // Limpiar el mensaje después de un tiempo
                }, 2000);
            }
        });
    });

    $("#btn-cancelar").on('click', function () {
        $("#form")[0].reset();
        $("#nombre").focus();
        $("#listar").val("cargar");
    });

    $('#buscador').on('keyup', function () {
        var buscador = $(this).val();
        $.ajax({
            data: {listar: 'buscador', buscador: buscador},
            url: 'jsp/clientes.jsp',
            type: 'post',
            success: function (response) {
                $("#resultado tbody").html(response);
            }
        });
    });

    function rellenarjs(a, b,c,d,e) {
        $("#pkid").val(a);
        $("#nombre").val(b);
        $("#ci").val(c);
        $("#contacto").val(d);
        $("#direccion").val(e);
        $("#listar").val("modificar");
    }

</script>

<%@include file="footer.jsp" %>