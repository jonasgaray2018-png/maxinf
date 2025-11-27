<%@include file="header.jsp" %>
<tr>
<div class="container">
    <div class="row">
        <div class="col-md-6">
            <form id="form">
                <h4>Formulario de Usuarios</h4>
                <input type="hidden" id="listar" name="listar" value="cargar">
                <input type="hidden" id="pkid" name="pkid">
                <input type="hidden" name="listar" value="cargar">
                <div class="form-group">
                    <label for="nombre">Nombre:</label>
                    <input type="text" class="form-control" id="nombre" name="nombre" required tabindex="1">
                </div>
                <div class="form-group">
                    <label for="clave">Ci:</label>
                    <input type="text" class="form-control" id="ci" name="ci" required tabindex="2">
                </div>
                <div class="form-group">
                    <label for="clave">Clave:</label>
                    <input type="password" class="form-control" id="clave" name="clave" required tabindex="3">
                </div>

                <div class="form-group">
                    <label for="estado">Estado:</label>
                    <select class="form-control" id="estado" name="estado" required tabindex="4">
                        <option value="">Seleccione...</option>
                        <option value="activo">Activo</option>
                        <option value="inactivo">Inactivo</option>
                    </select>
                </div>
                <div class="form-group row mt-3">
                            <label for="pais" class="col-sm-4 col-form-label text-sm-right">ROL</label>
                            <div class="col-sm-8">
                                <div class="input-group">
                                    <input type="hidden" class="form-control" name="idrol" id="idrol" placeholder="click para asignar" tabindex="4">
                                    <input data-bs-target="#exampleModal2" data-bs-toggle="modal" type="text" class="form-control" name="rol" id="rol" onclick="" placeholder="click para asignar" readonly>
                                </div>
                            </div>
                        </div>
                <button type="button" id="boton" class="btn btn-primary" tabindex="6">Guardar</button>
                <button type="button" class="btn btn-secondary" id="btn-cancelar">Cancelar</button>
            </form>
            <div id="mensaje"></div>
        </div>
        <div class="col-md-6">
            <h4>Listados de usuarios</h4>
                  <button class="btn btn-success btn-add" onclick="window.open('reportesVista/ListaUsuarios.jsp', '_blank')">
                            <i class="fas fa-print"></i> IMPRIMIR
                        </button>
            <br>
            <div class="input-group" style="width: 463px;">
                <input type="text" class="form-control" placeholder="Buscar por nombre de usuario" id="buscador" name="buscador">
            </div>
            <br>
            <table class="table" id="resultado">
                <thead>
                    <tr>
                        <th>Id</th>
                        <th>Nombre</th>
                        <th>CI</th>
                        <th>Clave</th>
                        <th>Estado</th>
                        <th>Tipo</th>
                        <th>Acción</th>
                    </tr>
                </thead>
                <tbody>

                </tbody>
            </table>
        </div>
    </div>
</div>
   <!-- lista de paises-->
    <div class="modal fade" id="exampleModal2" aria-hidden="true" aria-labelledby="exampleModal2" tabindex="-1">
        <div class="modal-dialog">
            <div class="row">
                <div class="modal-content">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h1 class="col-form-label">LISTADO DE ROLES</h1>
                        <div>
                            <div class="search-bar">
                                <button class="btn btn-success btn-add" data-bs-toggle="modal" id="salirpais"  data-bs-target="#exampleModal1" title="volver al formulario">
                                    <i class="fas fa-times"></i> cancelar
                                </button>
                            </div>
                        </div>
                    </div>
                    <table class="table table-striped" id="resultadop">
                        <thead>
                            <tr>
                                <th>CODIGO</th>
                                <th>ROL</th>
                                <th>SELECCIONAR</th>
                            </tr>
                        </thead>
                        <tbody>

                        </tbody>
                    </table>
                </div>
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
        rellenarrol();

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
            url: 'jsp/usuarios.jsp',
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
                url: 'jsp/usuarios.jsp',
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
            url: 'jsp/usuarios.jsp',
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
            url: 'jsp/usuarios.jsp',
            type: 'post',
            success: function (response) {
                $("#resultado tbody").html(response);
            }
        });
    });
    function rellenarrol() {
        $.ajax({
            data: {listar: 'listarp'},
            url: 'jsp/usuarios.jsp',
            type: 'POST',
            success: function (response) {
                $("#resultadop tbody").html(response);
            }
        });
    }

    function rellenarjs(a, b,f, c, d, e) {
        $("#pkid").val(a);
        $("#nombre").val(b);
        $("#ci").val(f);
        $("#clave").val(c);
        $("#estado").val(d);
        $("#idrol").val(e);
        $("#listar").val("modificar");
    }
    function rellenarjsp(b, c) {
        $("#idrol").val(b);
        $("#rol").val(c);
    }
</script>

<%@include file="footer.jsp" %>