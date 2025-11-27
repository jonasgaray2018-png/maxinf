<%@include file="header.jsp" %>

<div class="container text-center">
    <div class="row">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h1 class="col-form-label">LISTADO DE PROVEEDORES</h1>
                    <button class="btn btn-success btn-add mt-2" onclick="window.open('reportesVista/ListaProveedores.jsp', '_blank')">
            <i class="fas fa-print"></i> IMPRIMIR
        </button>
            <div>
                <div class="search-bar">
                    <input type="text" class="form-control" id="buscador" placeholder="Buscar...">
                    <button class="btn btn-success btn-add" id="nuevo" data-bs-toggle="modal" data-bs-target="#exampleModal1" title="Agregar Nuevo">
                        <i class="fas fa-plus"></i> AGREGAR
                    </button>
                </div>
            </div>
        </div>
        <table class="table table-striped" id="resultado">
            <thead>
                <tr>
                    <th>CODIGO</th>
                    <th>NOMBRE</th>
                    <th>RUC</th>
                    <th>DIRECCION</th>
                    <th>TELEFONO</th>
                    <th>PAIS</th>
                    <th>ACCION</th>
                </tr>
            </thead>
            <tbody>
                <!-- resultado del slect  -->
            </tbody>
        </table>
    </div>
</div>

<!-- carga datos -->
<div class="modal fade" id="exampleModal1" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog" style="max-width: 600px;">
        <div class="modal-content">
            <form id="form">
                <div class="modal-header">
                    <h1 class="col-form-label">FORMULARIO DE PROVEEDORES</h1>
                    <input type="hidden" id="listar" name="listar" value="cargar">
                    <input type="hidden" id="pkid" name="pkid" value="">
                </div>
                <div class="modal-body">
                    <div class="form-group row">
                        <label for="nombre" class="col-sm-4 col-form-label text-sm-right">NOMBRE</label>
                        <div class="col-sm-8">
                            <input type="text" class="form-control" name="nombre" id="nombre" placeholder="Nombre">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label for="nombre" class="col-sm-4 col-form-label text-sm-right">RUC</label>
                        <div class="col-sm-8">
                            <input type="text" class="form-control" name="ruc" id="ruc" placeholder="Ruc">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label for="nombre" class="col-sm-4 col-form-label text-sm-right">DIRECCIÓN</label>
                        <div class="col-sm-8">
                            <input type="text" class="form-control" name="direccion" id="direccion" placeholder="direccion">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label for="nombre" class="col-sm-4 col-form-label text-sm-right">TELEFONO</label>
                        <div class="col-sm-8">
                            <input type="text" class="form-control" name="telefono" id="telefono" placeholder="Telefono">
                        </div>
                    </div>
                    <div class="form-group row mt-3">
                        <label for="pais" class="col-sm-4 col-form-label text-sm-right">PAIS</label>
                        <div class="col-sm-8">
                            <div class="input-group">
                                <input type="hidden" class="form-control" name="idpais" id="idpais" placeholder="click para asignar">
                                <input data-bs-target="#exampleModal2" data-bs-toggle="modal" type="text" class="form-control" name="pais" id="pais"  placeholder="click para asignar" readonly>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
            <div id="mensaje"></div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">CANCELAR</button>
                <input type="button" class="btn btn-success" id="boton" name="boton" value="PROCESAR">
            </div>
        </div>
    </div>
</div>
<!-- lista de paises-->
<div class="modal fade" id="exampleModal2" aria-hidden="true" aria-labelledby="exampleModal2" tabindex="-1">
    <div class="modal-dialog">
        <div class="row">
            <div class="modal-content">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h1 class="col-form-label">LISTADO DE PAIS</h1>
                    <div>
                        <div class="search-bar">
                            <input type="text" class="form-control" id="buscadorp" placeholder="Buscar...">
                            <button class="btn btn-success btn-add" data-bs-dismiss="modal" data-bs-toggle="modal" id="salirpais"  data-bs-target="#exampleModal1" title="volver al formulario">
                                <i class="fas fa-times"></i> cancelar
                            </button>
                        </div>
                    </div>
                </div>
                <table class="table table-striped" id="resultadop">
                    <thead>
                        <tr>
                            <th>CODIGO</th>
                            <th>PAIS</th>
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

<!-- eliminar dtos -->
<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">ELIMINAR REGISTRO</h5>
            </div>
            <div class="modal-body">
                <input type="hidden" id="listare" name="listare" value="eliminar">
                <input type="hidden" id="iedit" name="iedit" value="">
                EN VERDAD DESEA ELIMINAR EL REGISTRO?
            </div>
            <div id="mensaje2"></div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">CANCELAR</button>
                <button type="button" class="btn btn-primary" id="btneliminar" >ELIMINAR</button>
            </div>
        </div>
    </div>
</div>

<script>
    $(document).ready(function () {
        rellenardatos();
        rellenardatosp();

        $("#boton").on('click', function () {
            procesarFormulario();
        });
        $("#nuevo").on('click', function () {
            resetFormulario();
        });
        $("#btneliminar").on('click', function () {
            eliminarRegistro();
        });

        $("#buscador").on('keyup', function () {
            var value = $(this).val().toLowerCase();
            $("#resultado tbody tr").filter(function () {
                $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
            });
        });

        $("#buscadorp").on('keyup', function () {
            var value = $(this).val().toLowerCase();
            $("#resultadop tbody tr").filter(function () {
                $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
            });
        });
    });

    function rellenardatos() {
        $.ajax({
            data: {listar: 'listar'},
            url: 'jsp/proveedores.jsp',
            type: 'POST',
            success: function (response) {
                $("#resultado tbody").html(response);
            }
        });
    }

    function procesarFormulario() {
        var nombre = $("#nombre").val().trim();
        var clas = $("#ruc").val().trim();
        var tip = $("#direccion").val().trim();
        var cal = $("#telefono").val().trim();
        var mod = $("#pais").val().trim();
        var tt = /^[a-zA-Z0-9 _ñÑ]+$/;
        if (nombre === '' || clas === '' || tip === '' || cal === mod === '') {
            $("#mensaje").html('<div class="alert alert-danger" role="alert">Por favor, completa todos los campos antes de enviar.</div>');
            setTimeout(function () {
                $("#mensaje").html("");
            }, 2000);
            return;
        }
        if (!tt.test(nombre)) {
            $("#mensaje").html('<div class="alert alert-danger" role="alert">Por favor, utiliza solo caracteres alfanuméricos o guiones bajos</div>');
            setTimeout(function () {
                $("#mensaje").html("");
            }, 3000);
            return;
        }
        var formdata = $("#form").serialize();
        $.ajax({
            data: formdata,
            url: 'jsp/proveedores.jsp',
            type: 'post',
            success: function (response) {
                $("#mensaje").html(response);
                if (response.indexOf("Los datos ya existen") !== -1) {
                    setTimeout(function () {
                        $("#mensaje").html("");
                    }, 2000);
                } else {
                    rellenardatos();
                    resetFormulario();
                    setTimeout(function () {
                        $("#exampleModal1").modal('hide');
                        $("#mensaje").html("");
                    }, 2000);
                }
            }
        });
    }


    function eliminarRegistro() {
        var listare = $("#listare").val().trim();
        var pk = $("#iedit").val().trim();
        $.ajax({
            data: {listar: listare, pk: pk},
            url: 'jsp/proveedores.jsp',
            type: 'post',
            success: function (response) {
                $("#mensaje2").html(response);
                if (response.indexOf("Los datos son utilizados en otra tabla") !== -1) {
                    setTimeout(function () {
                        $("#mensaje2").html("");
                    }, 3000);
                } else {
                    rellenardatos();
                    setTimeout(function () {
                        $("#exampleModal").modal('hide');
                        $("#mensaje2").html("");
                    }, 2000);
                }
            }
        });
    }

    function resetFormulario() {
        $("#listar").val("cargar");
        $("#pkid").val("");
        $("#nombre").val("");
        $("#ruc").val("");
        $("#direccion").val("");
        $("#telefono").val("");
        $("#pais").val("");
    }

    function rellenarjs(a, b, c, d, e, f,g) {
        $("#pkid").val(a);
        $("#nombre").val(b);
        $("#ruc").val(c);
        $("#direccion").val(d);
        $("#telefono").val(e);
        $("#pais").val(f);
        $("#idpais").val(g);
        $("#listar").val("modificar");
    }
    function rellenardatosp() {
        $.ajax({
            data: {listar: 'listarp'},
            url: 'jsp/proveedores.jsp',
            type: 'POST',
            success: function (response) {
                $("#resultadop tbody").html(response);
            }
        });
    }
    function rellenarjsp(b, c) {
        $("#idpais").val(b);
        $("#pais").val(c);
    }
</script>

<%@include file="footer.jsp" %>