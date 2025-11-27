<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@include file="header.jsp" %>

    <div class="container mt-4">

    <!-- FILA: Título + Buscador + Botones -->
    <div class="row align-items-center mb-3">

        <!-- TÍTULO -->
        <div class="col-md-4 col-sm-12 mb-2 mb-md-0">
            <h4 class="mb-0">LISTADO DE PRODUCTOS</h4>
        </div>

        <!-- BUSCADOR -->
        <div class="col-md-4 col-sm-12 mb-2 mb-md-0">
            <input type="text" class="form-control" id="buscador" placeholder="Buscar...">
        </div>

        <!-- BOTONES -->
        <div class="col-md-4 col-sm-12 text-md-end text-center">
            <button class="btn btn-success me-2" id="nuevo" data-bs-toggle="modal" data-bs-target="#exampleModal1" title="Agregar Nuevo">
                <i class="fas fa-plus"></i> AGREGAR
            </button>

            <button class="btn btn-primary" onclick="window.open('reportesVista/ListaProductos.jsp', '_blank')">
                <i class="fas fa-print"></i> IMPRIMIR
            </button>
        </div>

    </div>

    <!-- TABLA -->
    <table class="table table-striped text-center" id="resultado">
        <thead>
            <tr>
                <th>CODIGO</th>
                <th>NOMBRE</th>
                <th>DESCRIPCION</th>
                <th>PRECIO COMPRA</th>
                <th>PRECIO VENTA</th>
                <th>STOCK</th>
                <th>GANANCIA</th>
                <th>ACCION</th>
            </tr>
        </thead>
        <tbody>
            <!-- registros dinámicos -->
        </tbody>
    </table>

</div>

    <!-- carga datos -->
    <div class="modal fade" id="exampleModal1" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog" style="max-width: 600px;">
            <div class="modal-content">
                <form id="form">
                    <div class="modal-header">
                        <h1 class="col-form-label">FORMULARIO DE PRODUCTOS</h1>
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
                            <label for="nombre" class="col-sm-4 col-form-label text-sm-right">DESCRIPCION</label>
                            <div class="col-sm-8">
                                <input type="text" class="form-control" name="descripcion" id="descripcion" placeholder="Descripcion">
                            </div>
                        </div>
                        <div class="form-group row">
                            <label for="nombre" class="col-sm-4 col-form-label text-sm-right">PRECIO COMPRA</label>
                            <div class="col-sm-8">
                                <input type="text" class="form-control" name="precio_compra" id="precio_compra" placeholder="Precio compra">
                            </div>
                        </div>
                        <div class="form-group row">
                            <label for="nombre" class="col-sm-4 col-form-label text-sm-right">PRECIO VENTA</label>
                            <div class="col-sm-8">
                                <input type="text" class="form-control" name="precio_venta" id="precio_venta" placeholder="Precio venta">
                            </div>
                        </div>
                        <div class="form-group row">
                            <label for="nombre" class="col-sm-4 col-form-label text-sm-right">STOCK</label>
                            <div class="col-sm-8">
                                <input type="text" class="form-control" name="stock" id="stock" placeholder="Stock">
                            </div>
                        </div>
                        
                        
                        <!-- <div class="form-group row mt-3">
                            <label for="proveedor" class="col-sm-4 col-form-label text-sm-right">PROVEEDOR</label>
                            <div class="col-sm-8">
                                <div class="input-group">
                                    <input type="hidden" class="form-control" name="idprov" id="idprov" placeholder="click para asignar">
                                    <input data-bs-target="#exampleModal3" data-bs-toggle="modal" type="text" class="form-control" name="prov" id="prov"  placeholder="click para asignar" readonly>
                                </div>
                            </div>
                        </div>-->
                        
                        
                        <div class="form-group">
                            <label for="proveedor" class="control-label">PROVEEDOR</label>
                            <select class="form-control" name="idproveedor" id="idproveedor">
                                <option value="">-- Seleccione un proveedor --</option>
        <%
            Connection conn = null;
            Statement stProv = null;
            ResultSet rsProv = null;

            // Obtener proveedor seleccionado, si existe
            String proveedorSeleccionado = request.getParameter("idproveedor");

            try {
                Class.forName("org.postgresql.Driver");  // Usa tu driver correcto
                conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/maxinfd", "postgres", "1");

                stProv = conn.createStatement();
                rsProv = stProv.executeQuery("SELECT idproveedor, nombre FROM proveedores ORDER BY idproveedor");

                while (rsProv.next()) {
                    String idProv = rsProv.getString("idproveedor");
                    String nombreProv = rsProv.getString("nombre");
                    String selected = "";

                    if (idProv.equals(proveedorSeleccionado)) {
                        selected = "selected";
                    }
        %>
            <option value="<%= idProv %>" <%= selected %>><%= nombreProv %></option>
        <%
                }
            } catch (Exception e) {
                out.println("<option>Error al cargar proveedores</option>");
            } finally {
                try { if (rsProv != null) rsProv.close(); } catch (Exception e) {}
                try { if (stProv != null) stProv.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        %>
    </select>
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
    <!-- lista de proveedores-->
    <div class="modal fade" id="exampleModal2" aria-hidden="true" aria-labelledby="exampleModal2" tabindex="-1">
        <div class="modal-dialog">
            <div class="row">
                <div class="modal-content">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h1 class="col-form-label">LISTADO DE PROVEEDORES</h1>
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
                                <th>NOMBRE</th>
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
    src="https://code.jquery.com/jquery-3.6.0.min.js">
    $(document).ready(function () {
        $("#nuevo").on("click", function () {
            resetFormulario();
            $("#exampleModal11").modal("show");
        });
        function resetFormulario() {
        //agregué lo primero
            $("#pkid").val("");
            $("#nombre").val("");
            $("#descripcion").val("");
            $("#precio_compra").val("");
            $("#precio_venta").val("");
            $("#stock").val("");    // ID oculto del país
            $("#idproveedor").val("");  // Limpia mensajes de validación
            // No toques $("#listar") aquí
        }
        //buscarproveedor();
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



    /*function buscarproveedor() {
        $.ajax({
            data: {listar: 'buscarproveedor'},
            url: 'jsp/busqueda.jsp',
            type: 'post',
            beforeSend: function () {
            },
            success: function (response) {
                $("#idproveedor").html(response);
            }
        });
    }*/
    
    function rellenardatos() {
        $.ajax({
            data: {listar: 'listar'},
            url: 'jsp/productos.jsp',
            type: 'POST',
            success: function (response) {
                $("#resultado tbody").html(response);
            }
        });
    }
                /*function procesarFormulario() {
                    var nombre = $("#nombre").val().trim();
                    var clas = $("#descripcion").val().trim();
                    var tip = $("#precio_compra").val().trim();
                    var cal = $("#precio_venta").val().trim();
                    var stock = $("#stock").val().trim();
                    if (stock === '') {
                        $("#mensaje").html('<div class="alert alert-danger" role="alert">Por favor, completa todos los campos antes de enviar.</div>');
                        setTimeout(function () {
                            $("#mensaje").html("");
                        }, 2000);
                        return;
                    }
                    var tt = /^[a-zA-Z0-9 _ñÑ]+$/;
                    if (nombre === '' || clas === '' || tip === '' || cal === '') {
                        $("#mensaje").html('<div class="alert alert-danger" role="alert">Por favor, completa todos los campos antes de enviar.</div>');
                        setTimeout(function () {
                            $("#mensaje").html("");
                        }, 2000);
                        return;
                    }
                    var proveedor = $("#idproveedor").val();
                    if (proveedor === null || proveedor === '') {
                        $("#mensaje").html('<div class="alert alert-danger" role="alert">Por favor, selecciona un proveedor.</div>');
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
                        url: 'jsp/productos.jsp',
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
                }*/
    
    function procesarFormulario() {
        var nombre = $("#nombre").val().trim();
        var descripcion = $("#descripcion").val().trim();
        var precio_compra = $("#precio_compra").val().trim();
        var precio_venta = $("#precio_venta").val().trim();
        var stock = $("#stock").val().trim();
        var proveedor = $("#idproveedor").val();
        var tt = /^[a-zA-Z0-9 _ñÑ]+$/;

        if (nombre === '' || descripcion === '' || precio_compra === '' || precio_venta === '' || stock === '' || proveedor === '') {
            $("#mensaje").html('<div class="alert alert-danger" role="alert">Por favor, completa todos los campos antes de enviar.</div>');
            setTimeout(() => $("#mensaje").html(""), 3000);
            return;
        }

        if (!tt.test(nombre)) {
            $("#mensaje").html('<div class="alert alert-danger" role="alert">Por favor, utiliza solo caracteres alfanuméricos en el nombre.</div>');
            setTimeout(() => $("#mensaje").html(""), 3000);
            return;
        }

        var formdata = $("#form").serialize();
        $.ajax({
            data: formdata,
            url: 'jsp/productos.jsp',
            type: 'post',
            success: function (response) {
                $("#mensaje").html(response);
                if (response.includes("Los datos ya existen")) {
                    setTimeout(() => $("#mensaje").html(""), 2000);
                } else {
                    rellenardatos();
                    resetFormulario();
                    setTimeout(() => {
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
            url: 'jsp/productos.jsp',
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

    /*function resetFormulario() {
        $("#listar").val("cargar");
        $("#pkid").val("");
        $("#nombre").val("");
        $("#descripcion").val("");
        $("#precio_compra").val("");
        $("#precio_venta").val("");
        $("#stock").val("");
    }*/
    
    

    function rellenarjs(a, b, c, d,e,f) {
        $("#pkid").val(a);
        $("#nombre").val(b);
        $("#descripcion").val(c);
        $("#precio_compra").val(d);
        $("#precio_venta").val(e);
        $("#stock").val(f);
        $("#listar").val("modificar");
    }
    function rellenardatosp() {
        $.ajax({
            data: {listar: 'listarp'},
            url: 'jsp/productos.jsp',
            type: 'POST',
            success: function (response) {
                $("#resultadop tbody").html(response);
            }
        });
    }
    /*function rellenarjsp(b, c) {
        $("#idprov").val(b);
        $("#prov").val(c);
    }*/
    function rellenarjsp(id, nombre) {
        document.getElementById("idproveedor").value = id;
        document.getElementById("nombreproveedor").value = nombre;
        $('#modalProveedores').modal('hide'); // Opcional: cerrar modal después de seleccionar
    }

</script>

<%@include file="footer.jsp" %>