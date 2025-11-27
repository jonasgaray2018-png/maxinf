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
            <h4><i></i>Venta de Articulos</h4><br>

            <div class="row">
                <div class="col-lg-3 ds">Ñ
                    <!--COMPLETED ACTIONS DONUTS CHART-->
                    <h5>DATOS DEL CLIENTE</h5>

                    <div class="form-group">
                        <label for="idclientes" class="control-label">Nombre:</label>
                        <select class="form-control" name="idclientes" id="idclientes" onchange="dividircliente(this.value)">
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="ruc" class="control-label">RUC</label>
                        <input type="hidden" id="codcliente" name="codcliente">
                        <input class="form-control" type="text" value="" name="ruc" id="ruc" onKeyUp="this.value = this.value.toUpperCase();" autocomplete="off" placeholder="Cédula" readonly="readonly" required><small><span class="symbol required"></span> </small>
                    </div>

                    <div class="form-group">
                        <label for="fecharegistro" class="control-label">Fecha de Venta:</label>
                        <input class="form-control" type="text" name="fecharegistro" id="fecharegistro" onKeyUp="" autocomplete="off" placeholder="Ingrese Fecha" value="<%= fechaFormateada%>" readonly>
                    </div>
                    
                    <div class="form-group">
                        <label for="metodo_pago" class="control-label">Método de Pago:</label>
                        <select name="metodo_pago" id="metodo_pago" class="form-control">
                            <option value="E">Efectivo</option>
                            <option value="J">Tarjeta</option>
                            <option value="T">Tranferencia</option>
                        </select>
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
                                    <h4 class="mb"><i class="fa fa-archive"></i> <strong>Detalle De Venta</strong> </h4>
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
                                                <label for="precio" class="control-label">Precio Venta: <span class="symbol required"></span></label>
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
                                        <button type="button" name="agregar" value="agregar" id="AgregaProductoVentas" class="btn btn-primary" onclick=""><span class="fa fa-shopping"></span> Agregar</button>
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

                                                    <!--tr>
    <td><span class="Estilo9"><label>Descuento:</label></span></td>
    <td><div align="right" class="Estilo9"><label id="lbldescuento" name="lbldescuento">0.00</label><input type="hidden" name="txtDescuento" id="txtDescuento" value="0.00"/></div></td>
    </tr-->
                                                    <tr>
                                                        <td><span class="Estilo9"><label>Total:</label></span></td>
                                                        <td>
                                                            <div align="right" class="Estilo9"><label id="lbltotal" name="lbltotal"></label><input type="hidden" name="txtTotal" id="txtTotal" value="0.00" />
                                                                <input type="hidden" name="txtTotalVenta" id="txtTotalVenta" value="" />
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
        buscarcliente();
        buscarproducto();
    });
    function buscarcliente() {
        $.ajax({
            data: {listar: 'buscarcliente'},
            url: 'jsp/busqueda.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#idclientes").html(response);
            }
        });
    }
    function buscarproducto() {
        $.ajax({
            data: {listar: 'buscarproducto'},
            url: 'jsp/busqueda.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#idproducto").html(response);
            }
        });
    }
    function dividircliente(a) {
        // alert(a)
        datos = a.split(',');
        //alert(datos[0]);
        //alert(datos[1])
        $("#codcliente").val(datos[0]);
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

    $("#AgregaProductoVentas").click(function () {
        
        // Validar campos obligatorios
        let nombre = $("#idclientes").val();
        let producto = $("#idproducto").val();      
        let cantidad = $("#cantidad").val(); 
        
         // Validar que no estén vacíos (puedes agregar más campos)
        if (nombre === "" || producto === "" || cantidad === "") {
            alert("Por favor, complete todos los campos obligatorios.");
            return; // Salir para que no siga con la petición ajax
        }
        
        datosform = $("#form").serialize();
        $.ajax({
            data: datosform,
            url: 'jsp/ventas.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
               alert("¡VENTA AGREGADA CORRECTAMENTE!");
                $("#respuesta").html(response);
                mostrardetalles();
            }
        });
    });
    
    
    /*$("#AgregaProductoVentas").click(function () {
        datosform = $("#form").serialize();

        $.ajax({
            data: datosform,
            url: 'jsp/ventas.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                $("#respuesta").html(response);
                mostrardetalles();

                // Validar si el mensaje contiene el texto esperado
                if (response.includes("Venta registrada correctamente")) {
                    // Usamos SweetAlert (si lo tienes) o alert normal
                    alert("? ¡Venta registrada con éxito!");
                } else if (response.includes("error PSQL")) {
                    alert("? Error al registrar la venta");
                }
            }
        });
    });
    
    Swal.fire({
        icon: 'success',
        title: '¡Éxito!',
        text: 'Venta registrada correctamente',
        confirmButtonColor: '#28a745'
    });*/



    function mostrardetalles() {
        $.ajax({
            data: {listar: 'mostrardetalle'},
            url: 'jsp/ventas.jsp',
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
            url: 'jsp/ventas.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {//alert(response)
                $("#lbltotal").html(response);
                $("#txtTotalVenta").val(response);
            }
        });
    }

    $("#eliminarregistrodetalle").click(function () {

        pkd = $("#pkdelete").val();
        $.ajax({
            data: {listar: 'eliminardetalle', pkd: pkd},
            url: 'jsp/ventas.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {//alert(response)
                //$("#lbltotal").html(response);
                mostrardetalles();
                mostrartotales();
            }
        });

    });

    /*$("#btn-submit").click(function () {
        total = $("#txtTotalVenta").val();
        //alert(total + 'fuera del ajax')
        $.ajax({
            data: {listar: 'finalizar', total: total},
            url: 'jsp/ventas.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                //alert(response)
                //$("#lbltotal").html(response);
                //mostrardetalles();
                //mostrartotales();
                location.href = 'listaventas.jsp';
            }
        });
    });*/
    
    
    $("#btn-submit").click(function () {
        // Validar campos obligatorios
        let nombre = $("#idclientes").val();
        let producto = $("#idproducto").val();      
        let cantidad = $("#cantidad").val();          
        let metodo_pago = $("#metodo_pago").val();

        // Validar que no estén vacíos (puedes agregar más campos)
        if (nombre === "" || producto === "" || cantidad === "") {
            alert("Por favor, complete todos los campos obligatorios.");
            return; // Salir para que no siga con la petición ajax
        }
        total = $("#txtTotalVenta").val();
        // Si pasan la validación, hacer ajax y mostrar alert de éxito
        $.ajax({
            data: { listar: 'finalizar', total: total },
            url: 'jsp/ventas.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                // Mostrar alert de éxito y luego redirigir
                alert("VENTA REGISTRADA");
                location.href = 'listaventas.jsp';
            },
            error: function() {
                alert("Error en el registro de la venta.");
            }
        });
    });





    $("#btn-cancel").click(function () {

        $.ajax({
            data: {listar: 'cancelar'},
            url: 'jsp/ventas.jsp',
            type: 'post',
            beforeSend: function () {
                //$("#resultado").html("Procesando, espere por favor...");
            },
            success: function (response) {
                //$("#lbltotal").html(response);
                //mostrardetalles();
                //mostrartotales();
                location.href = 'listaventas.jsp';
            }
        });
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<%@include file="footer.jsp" %>