<%@include file="conexion.jsp" %>

<%    HttpSession sesion = request.getSession();
    if (request.getParameter("listar").equals("cargar")) {
        /* DATOS PARA LA CABECERA */
        String codcliente = request.getParameter("codcliente");
        String fecharegistro = request.getParameter("fecharegistro");
        String metodo_pago = request.getParameter("metodo_pago");

        /* DATOS PARA EL DETALLE */
        String codproducto = request.getParameter("codproducto");
        String precio = request.getParameter("precio");
        String cantidad = request.getParameter("cantidad");

        try {
            Statement st = null;
            ResultSet rs = null;
            ResultSet pk = null;
            st = conn.createStatement();

            /* ? 1. Verificar el stock actual del producto */
            rs = st.executeQuery("SELECT stock FROM productos WHERE idproducto = '" + codproducto + "'");
            if (!rs.next()) {
                out.println("? Error: el producto no existe.");
                return;
            }

            int stockActual = rs.getInt("stock");
            int cantVenta = Integer.parseInt(cantidad);

            /* ? 2. Validar si hay suficiente stock */
            if (cantVenta > stockActual) {
                out.println("<script type='text/javascript'>");
                out.println("alert('?? Stock insuficiente. Disponible: " + stockActual + ", solicitado: " + cantVenta + "');");
                out.println("window.history.back();"); // vuelve a la página anterior
                out.println("</script>");
                return;
            }

            /* ? 3. Verificar si ya existe una venta pendiente */
            rs = st.executeQuery("SELECT idventa FROM ventas WHERE estado = 'Pendiente';");

            String idventa = null;
            if (rs.next()) {
                idventa = rs.getString("idventa");
            } else {
                /* Crear nueva cabecera de venta */
                st.executeUpdate("INSERT INTO ventas(fecha, idcliente, forma_pago, estado) "
                        + "VALUES ('" + fecharegistro + "','" + codcliente + "','" + metodo_pago + "','Pendiente')");

                pk = st.executeQuery("SELECT idventa FROM ventas WHERE estado = 'Pendiente' ORDER BY idventa DESC LIMIT 1;");
                pk.next();
                idventa = pk.getString("idventa");
            }

            /* ? 4. Insertar el detalle de la venta */
            st.executeUpdate("INSERT INTO detalle_venta(idventa, idproducto, cantidad, precio) "
                    + "VALUES ('" + idventa + "','" + codproducto + "','" + cantidad + "','" + precio + "')");

            /* ? 5. Actualizar el stock del producto */
            st.executeUpdate("UPDATE productos SET stock = stock - " + cantidad + " WHERE idproducto = '" + codproducto + "'");

            out.println("? Venta registrada correctamente y stock actualizado.");

        } catch (Exception e) {
            out.println("?? Error PSQL: " + e);
        }
    }
    if (request.getParameter("listar").equals("mostrardetalle")) {
        try {
            Statement st = null;
            ResultSet rs = null;
            ResultSet pk = null;
            st = conn.createStatement();
            rs = st.executeQuery("select idventa from ventas where estado='Pendiente';");
            rs.next();
            pk = st.executeQuery("select dt.iddetalle_venta,p.nombre,dt.precio,dt.cantidad from detalle_venta dt, productos p where dt.idproducto=p.idproducto and dt.idventa=" + rs.getString(1));
            while (pk.next()) {
                String precio = pk.getString(3);
                String cantidad = pk.getString(4);
                Integer precio1 = Integer.parseInt(precio);
                Integer cantidad1 = Integer.parseInt(cantidad);
                int calcular = precio1 * cantidad1;
%>
<tr>
    <td>
        <i class="fa fa-trash" data-toggle="modal" data-target="#exampleModal" style="color:blue" onclick="$('#pkdelete').val(<% out.print(pk.getString(1));%>)"></i>

    </td>
    <td> <% out.print(pk.getString(2));%></td>
    <td> <%out.print(pk.getString(3));%></td>
    <td><% out.print(pk.getString(4));%></td>
    <td><% out.print(calcular);%></td>


</tr>
<%}
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }

    }
    if (request.getParameter("listar").equals("mostrartotales")) {
        try {
            Statement st = null;
            ResultSet rs = null;
            ResultSet pk = null;
            int sumador = 0;
            st = conn.createStatement();
            rs = st.executeQuery("select idventa from ventas where estado='Pendiente';");
            rs.next();
            pk = st.executeQuery("select dt.iddetalle_venta,p.nombre,dt.precio,dt.cantidad from detalle_venta dt, productos p where dt.idproducto=p.idproducto and dt.idventa=" + rs.getString(1));
            while (pk.next()) {
                String precio = pk.getString(3);
                String cantidad = pk.getString(4);
                Integer precio1 = Integer.parseInt(precio);
                Integer cantidad1 = Integer.parseInt(cantidad);
                int calcular = precio1 * cantidad1;
                sumador += calcular;
            }

            out.println(sumador);
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }

    }
    if (request.getParameter("listar").equals("eliminardetalle")) {
        String pkid = request.getParameter("pkd");

        try {
            Statement st = null;
            st = conn.createStatement();
            st.executeUpdate("delete from detalle_venta where iddetalle_venta=" + pkid + "");
            //out.println("<div class='alert alert-success' role='alert'>Datos eliminados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }
    }
    if (request.getParameter("listar").equals("cancelar")) {
        Statement st = null;
        ResultSet rs = null;

        try {
            st = conn.createStatement();
            rs = st.executeQuery("select idventa from ventas where estado='Pendiente';");
            rs.next();
            st.executeUpdate("update ventas set estado ='Cancelado' where idventa =" + rs.getString(1) + "");
            //out.println("<div class='alert alert-success' role='alert'>Datos modificados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }
    }
    if (request.getParameter("listar").equals("finalizar")) {
        /* out.print("dentro del controlador");
        out.print(request.getParameter("total"));
        String totgral = request.getParameter("total");
        Integer totgral1 = Integer.parseInt(totgral);*/

        Statement st = null;
        ResultSet rs = null;

        try {
            st = conn.createStatement();
            rs = st.executeQuery("select idventa from ventas where estado='Pendiente';");
            rs.next();
            st.executeUpdate("update ventas set estado ='Finalizado', total=" + request.getParameter("total") + " where idventa =" + rs.getString(1) + "");
            //out.println("<div class='alert alert-success' role='alert'>Datos modificados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }
    }
    if (request.getParameter("listar").equals("mostrarventas")) {
        try {
            Statement st = null;
            ResultSet rs = null;
            ResultSet pk = null;
            st = conn.createStatement();

            pk = st.executeQuery("SELECT v.idventa, TO_CHAR(v.fecha, 'dd/mm/YYYY'), c.nombre, CASE WHEN v.forma_pago = 'E' THEN 'Efectivo' WHEN v.forma_pago = 'T' THEN 'Transferencia'ELSE 'Tarjeta' END AS metodo_pago, v.total "
                    + "FROM ventas v JOIN clientes c ON v.idcliente = c.idcliente WHERE v.estado = 'Finalizado' order by idventa desc;");
            while (pk.next()) {

%>
<tr>

    <td><%out.print(pk.getString(1));%></td>
    <td><% out.print(pk.getString(2));%></td>
    <td><% out.print(pk.getString(3));%></td>
    <td><% out.print(pk.getString(4));%></td>
    <td><% out.print("Gs. "+pk.getString(5));%></td>

    <td>
        <i class="fa fa-trash" data-toggle="modal" data-target="#exampleModal" style="color:blue" onclick="$('#pkdelete').val(<% out.print(pk.getString(1));%>)"></i>
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Venta_reporte.jsp?param=<%= pk.getString(1)%>', '_blank')">
            <i class="fas fa-print"></i>
        </button>
    </td>

</tr>
<%}
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }

    }

    if (request.getParameter("listar").equals("anularventas")) {
        Statement st = null;
        ResultSet rs = null;
        //String totgral = request.getParameter("pkd");
        try {
            st = conn.createStatement();

            st.executeUpdate("update ventas set estado ='Anulado' where idventa =" + request.getParameter("pkd") + "");
            //out.println("<div class='alert alert-success' role='alert'>Datos modificados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }
    }
%>
