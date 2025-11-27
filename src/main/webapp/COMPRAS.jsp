<%@include file="header.jsp" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    // Obtener la fecha actual
    Date fechaActual = new Date();

    // Crear un formateador de fecha
    SimpleDateFormat formateadorFecha = new SimpleDateFormat("dd-MM-yyyy");

    // Formatear la fecha
    String fechaFormateada = formateadorFecha.format(fechaActual);
%>
<div class="content-wrapper">
    <section class="content">
        <form action="#" id="form" enctype="multipart/form-data" method="POST" role="form" class="form-horizontal form-groups-bordered">
            <input type="hidden" id="listar" name="listar" value="cargar"/>
            <h4><i></i>Compra de Articulos</h4><br>


            <div class="row">
                <div class="col-lg-3 ds">
                    <!--COMPLETED ACTIONS DONUTS CHART-->
                    <h5>DATOS DEL PROVEEDOR

                    </h5>

                    <div class="form-group">
                        <label for="idproveedor" class="control-label">Nombre:</label>

                        <select class="form-control" name="idproveedor" id="idproveedor" onchange="dividircliente(this.value)">

                        </select>
                    </div>

                    <div class="form-group">
                        <label for="ruc" class="control-label">RUC</label>
                        <input type="hidden" id="codproveedor" name="codproveedor">
                        <input class="form-control" type="text" value="" name="ruc" id="ruc" onKeyUp="this.value = this.value.toUpperCase();" autocomplete="off" placeholder="Cédula" readonly="readonly" required><small><span class="symbol required"></span> </small>
                    </div>

                    <div class="form-group">
                        <label for="fecharegistro" class="control-label">Fecha de Compra:</label>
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
                                    <h4 class="mb"><i class="fa fa-archive"></i> <strong>Detalle De Compra</strong> </h4>
                                </div>
                                <div class="panel-body">

                                    <div id="error">
                                        <!-- error will be shown here ! -->
                                    </div>
                                    <div class="row">


                                        <div class="col-md-5">
                                            <div class="form-group">
                                                <label for="idproductop" class="control-label">Busqueda de Articulo: <span class="symbol required"></span></label>
                                                <input type="hidden" id="codproducto" name="codproducto">
                                                <select class="form-control" name="idproductop" id="idproductop" onchange="dividirproducto(this.value)">

                                                </select>
                                            </div>
                                        </div>

                                        <div class="col-md-3">
                                            <div class="form-group">
                                                <label for="precio" class="control-label">Precio Compra: <span class="symbol required"></span></label>
                                                <input class="form-control" type="text" name="precio" id="precio" autocomplete="off" placeholder="precio" required onkeyup="puntitos(this, this.value.charAt(this.value.length - 1))" readonly="readonly">
                                            </div>
                                        </div>


                                        <div class="col-md-2">
                                            <div class="form-group">
                                                <label for="cantidad" class="control-label">Cantidad: <span class="symbol required"></span></label>
                                                <input class="form-control number" value="1" type="text" name="cantidad" id="cantidad" onKeyUp="this.value = this.value.toUpperCase();" autocomplete="off" placeholder="Cantidad">
                                            </div>
                                        </div>

                                    </div>



                                    <div align="right">
                                        <button type="button" name="agregar" value="agregar" id="AgregaProductoCompras" class="btn btn-primary" onclick=""><span class="fa fa-shopping"></span> Agregar</button>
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
                                                                <div align="center">Costo</div>
                                                            </th>
                                                            <th>
                                                                <div align="center">Cantidad</div>
                                                            </th>
                                                            <th>
                                                                <div align="center">Total</div>
                                                            </th>

                                                        </tr>
                                                    </thead>

                                                    <tbody id="resultados">

                                                    </tbody>

                                                </table>
                                                <table width="302" id="carritototal">

                                                    <tr>
                                                        <td><span class="Estilo9"><label>Total:</label></span></td>
                                                        <td>
                                                            <div align="right" class="Estilo9"><label id="lbltotal" name="lbltotal"></label><input type="hidden" name="txtTotal" id="txtTotal" value="0.00"/>
                                                                <input type="hidden" name="txtTotalCompra" id="txtTotalCompra" value="" />
                                                            </div>
                                                        </td>
                                                    </tr>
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
        buscarproveedor();
        buscarproducto();
    });
    function buscarproveedor() {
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
    }
    function buscarproducto() {
        $.ajax({
            data: {listar: 'buscarproductop'},
            url: 'jsp/busqueda.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#idproductop").html(response);
            }
        });
    }
    function dividircliente(a) { //es el proveedor
        // alert(a)
        datos = a.split(',');
        //alert(datos[0]);
        //alert(datos[1])
        $("#codproveedor").val(datos[0]);
        $("#ruc").val(datos[1]);
    }

    function dividirproducto(a) {
        //alert(a);
        datos = a.split(',');
        //alert(datos[0]);
        //alert(datos[1])
        $("#codproducto").val(datos[0]);
        $("#precio").val(datos[1]);
    }

    $("#AgregaProductoCompras").click(function () {
        
        // Validar campos obligatorios
        let nombre = $("#idproveedor").val();
        let producto = $("#idproductop").val();      
        let cantidad = $("#cantidad").val(); 
        
         // Validar que no estén vacíos (puedes agregar más campos)
        if (nombre === "" || producto === "" || cantidad === "") {
            alert("Por favor, complete todos los campos obligatorios.");
            return; // Salir para que no siga con la petición ajax
        }
        
        datosform = $("#form").serialize();
        $.ajax({
            data: datosform,
            url: 'jsp/compras.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                alert("¡COMPRA AGREGADA CORRECTAMENTE!");
                $("#respuesta").html(response);
                mostrardetalles();
            }
        });
        
    });

    function mostrardetalles() {
        $.ajax({
            data: {listar: 'mostrardetalle'},
            url: 'jsp/compras.jsp',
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

    function mostrartotales() {
        $.ajax({
            data: {listar: 'mostrartotales'},
            url: 'jsp/compras.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                /*console.log("Respuesta del servidor: ", response);
                alert(response);*/
                $("#lbltotal").html(response);
                $("#txtTotalCompra").val(response);
            }
        });
    }

    $("#eliminarregistrodetalle").click(function () {

        pkd = $("#pkdelete").val();
        $.ajax({
            data: {listar: 'eliminardetalle', pkd: pkd},
            url: 'jsp/compras.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                //$("#lbltotal").html(response);
                mostrardetalles();
                mostrartotales();
            }
        });

    });

    $("#btn-submit").click(function () {
        
        let nombre = $("#idproveedor").val();
        let producto = $("#idproductop").val();      
        let cantidad = $("#cantidad").val(); 
        
        if (nombre === "" || producto === "" || cantidad === "") {
            alert("Por favor, complete todos los campos obligatorios.");
            return; // Salir para que no siga con la petición ajax
        }
        total = $("#txtTotalCompra").val();
        
        $.ajax({
            data: {listar: 'finalizar', total: total},
            url: 'jsp/compras.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                //alert(response)
                //$("#lbltotal").html(response);
                //mostrardetalles();
                //mostrartotales();
                alert("COMPRA REGISTRADA");
                location.href = 'listacompras.jsp';
            },
            error: function() {
                alert("Error en el registro de la compra.");
            }
        });
    });
    
    
    
    
    $("#btn-cancel").click(function () {

        $.ajax({
            data: {listar: 'cancelar'},
            url: 'jsp/compras.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                //$("#lbltotal").html(response);
                //mostrardetalles();
                //mostrartotales();
                location.href = 'listacompras.jsp';
            }
        });
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<%@include file="footer.jsp" %>