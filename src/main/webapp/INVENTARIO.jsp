<%@include file="header.jsp" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    // Obtener la fecha actual
    Date fechaActual = new Date();

    // Crear un formateador de fecha
    SimpleDateFormat formateadorFecha = new SimpleDateFormat("dd-MM-yyyy HH:mm");

    // Formatear la fecha
    String fechaFormateada = formateadorFecha.format(fechaActual);
%>
<div class="content-wrapper">
    <section class="content">
        <form action="#" id="form" enctype="multipart/form-data" method="POST" role="form" class="form-horizontal form-groups-bordered">
            <input type="hidden" id="listar" name="listar" value="cargar"/>
            <h4><i></i>Ajuste de Inventario</h4><br>

            <div class="row">
                <div class="col-lg-3 ds">
                    <!--COMPLETED ACTIONS DONUTS CHART-->
                    <h5>DATOS DEL AJUSTE</h5>

                    <div class="form-group">
                        <label for="motivo" class="control-label">Motivo:</label>
                        <textarea class="form-control" name="motivo" id="motivo"  autocomplete="off" placeholder="Ingrese el motivo de ajuste"></textarea>
                    </div>

                    <div class="form-group">
                        <label for="fecharegistro" class="control-label">Fecha de Venta:</label>
                        <input class="form-control" type="text" name="fecharegistro" id="fecharegistro" onKeyUp="" autocomplete="off" placeholder="Ingrese Fecha" value="<%= fechaFormateada%>" readonly>
                    </div>
                    <hr>
                    <br>

                </div><!-- /col-lg-3 -->

                <div class="col-lg-9">

                    <div class="row">
                        <!-- TWITTER PANEL -->
                        <div class="col-lg-12">
                            <div class="panel panel-border panel-warning widget-s-1">
                                <div class="panel-heading">
                                    <h4 class="mb"><i class="fa fa-archive"></i> <strong>Detalle De Ajuste</strong> </h4>
                                </div>
                                <div class="panel-body">

                                    <div id="error">
                                        <!-- error will be shown here ! -->
                                    </div>
                                    <div class="row">

                                        <div class="col-md-5">
                                            <div class="form-group">
                                                <label for="idproducto" class="control-label">Busqueda de Articulo: <span class="symbol required"></span></label>
                                                <input type="hidden" id="codproducto" name="codproducto">
                                                <select class="form-control" name="idproducto" id="idproducto" onchange="dividirproducto(this.value)">

                                                </select>
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label for="stock" class="control-label">Stock: <span class="symbol required"></span></label>
                                                <input class="form-control" type="text" name="stock" id="stock" autocomplete="off" placeholder="stock" required onkeyup="puntitos(this, this.value.charAt(this.value.length - 1))" readonly="readonly">
                                            </div>
                                        </div>

                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <label for="stock_nuevo" class="control-label">Stock Nuevo: <span class="symbol required"></span></label>
                                                <input class="form-control number" value="1" type="text" name="stock_nuevo" id="stock_nuevo" onKeyUp="this.value = this.value.toUpperCase();" autocomplete="off" placeholder="stock Nuevo">
                                            </div>
                                        </div>

                                    </div>

                                    <div align="right">
                                        <button type="button" name="agregar" value="agregar" id="AgregaProductoAjuste" class="btn btn-primary" onclick=""><span class="fa fa-shopping"></span> Agregar</button>
                                        <div id="respuesta"></div>
                                    </div>
                                    <hr>

                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="table-responsive">
                                                <table class="table table-striped table-bordered dt-responsive nowrap" id="carrito">
                                                    <thead>
                                                        <tr>
                                                            <th>
                                                                <div align="center">Acción</div>
                                                            </th>

                                                            <th>
                                                                <div align="center">Articulo</div>
                                                            </th>

                                                            <th>
                                                                <div align="center">Stock</div>
                                                            </th>
                                                            <th>
                                                                <div align="center">Stock Nuevo</div>
                                                            </th>
                                                            <th>
                                                                <div align="center">Diferencia</div>
                                                            </th>

                                                        </tr>
                                                    </thead>

                                                    <tbody id="resultados">

                                                    </tbody>

                                                </table>
                                                <table width="302" id="carritototal">

                                                </table>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="modal-footer">
                                        <button class="btn btn-danger" type="reset" onclick="#" id="btn-cancel"><span class="fa fa-times"></span> Cancelar</button>
                                        <button type="button" name="btn-submit" id="btn-submit" class="btn btn-primary" onclick="#"><span class="fa fa-save"></span> Registrar</button>
                                    </div>

                                </div>
                            </div>
                        </div>

                    </div><!-- /row -->
                </div><!-- /col-lg-9 END SECTION MIDDLE -->


                <!-- **********************************************************************************************************************************************************
              RIGHT SIDEBAR CONTENT
              *********************************************************************************************************************************************************** -->
        </form>
    </section>
</div>

</div>
<!-- Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="exampleModalLabel">Eliminar Registro</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                ¿Está seguro que desea eliminar el registro?
                <input type="hidden" id="pkdelete" name="pkdelete"/>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">NO</button>
                <button type="button" id="eliminarregistrodetalle" class="btn btn-primary" data-dismiss="modal">SI</button>
            </div>
        </div>
    </div>
</div>


<script>
    $(document).ready(function () {
        buscarproducto();
    });
    function buscarproducto() {
        $.ajax({
            data: {listar: 'buscarproducto'},
            url: 'jsp/inventario.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#idproducto").html(response);
            }
        });
    }

    function dividirproducto(a) {
        //alert(a);
        datos = a.split(',');
        //alert(datos[0]);
        //alert(datos[1])
        $("#codproducto").val(datos[0]);
        $("#stock").val(datos[1]);

    }

    $("#AgregaProductoAjuste").click(function () {

        // Validar campos obligatorios
        let motivo = $("#motivo").val();
        let producto = $("#codproducto").val();
        let stock_nuevo = $("#stock_nuevo").val();

        if (motivo === "" || producto === "" || stock_nuevo === "") {
            alert("Por favor, complete todos los campos obligatorios.");
            return;
        }

        datosform = $("#form").serialize();

        $.ajax({
            data: datosform,
            url: 'jsp/inventario.jsp',
            type: 'post',
            success: function (response) {
                alert("¡ARTICULO AGREGADO CORRECTAMENTE!");
                $("#respuesta").html(response);
                mostrardetalles();
            }
        });
    });


    function mostrardetalles() {
        $.ajax({
            data: {listar: 'mostrardetalle'},
            url: 'jsp/inventario.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#resultados").html(response);
                mostrartotales();
            }
        });
    }


    $("#eliminarregistrodetalle").click(function () {

        let pkd = $("#pkdelete").val();

        $.ajax({
            data: {listar: 'eliminardetalle', pkd: pkd},
            url: 'jsp/inventario.jsp',
            type: 'post',
            success: function (response) {
                mostrardetalles();
            }
        });

    });


    $("#btn-submit").click(function () {
        let motivo = $("#motivo").val();
        if (motivo === "") {
            alert("Debe ingresar un motivo para el ajuste.");
            return;
        }

        // DESHABILITAR BOTÓN para que no haga doble clic
        $(this).prop("disabled", true);

        $.ajax({
            data: {listar: 'finalizar'},
            url: 'jsp/inventario.jsp',
            type: 'post',
            success: function (response) {
                response = response.trim(); // ? ESTO ES CLAVE

                if (response === "OK") {
                    alert("AJUSTE FINALIZADO CORRECTAMENTE");
                    location.href = 'listaInventario.jsp';
                } else {
                    alert("NO SE PUDO FINALIZAR\n\n" + response);
                    $("#btn-submit").prop("disabled", false); // volver a activar botón
                }
            },
            error: function () {
                alert("Error de comunicación con el servidor");
                $("#btn-submit").prop("disabled", false);
            }
        });
    });

    $("#btn-cancel").click(function () {

        $.ajax({
            data: {listar: 'cancelar'},
            url: 'jsp/inventario.jsp',
            type: 'post',
            success: function (response) {
                location.href = 'listaInventario.jsp';
            }
        });

    });
</script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<%@include file="footer.jsp" %>