<%@include file="conexion.jsp"%>
<%    HttpSession sesion = request.getSession();
    if (request.getParameter("listar").equals("cargar")) {
        /*DATOS PARA LA CABECERA*/
        String codcliente = request.getParameter("codproveedor");
        String fecharegistro = request.getParameter("fecharegistro");

        /*DATOS PARA EL DETALLE*/
        String codproducto = request.getParameter("codproducto");
        String precio = request.getParameter("precio");
        String cantidad = request.getParameter("cantidad");

        try {
            Statement st = null;
            ResultSet rs = null;
            ResultSet pk = null;
            st = conn.createStatement();

            /* CONSULTAMOS SI EXISTE UNA COMPRA EN ESTADO 'Pendiente' */
            rs = st.executeQuery("SELECT idcompra FROM compras WHERE estado = 'Pendiente';");

            String idcompra = null;
            if (rs.next()) {
                idcompra = rs.getString("idcompra");
            } else {
                // No hay cabecera pendiente, se crea una nueva
                st.executeUpdate("INSERT INTO compras(fecha, idproveedor, estado) VALUES ('" + fecharegistro + "','" + codcliente + "','Pendiente')");
                pk = st.executeQuery("SELECT idcompra FROM compras WHERE estado = 'Pendiente' ORDER BY idcompra DESC LIMIT 1;");
                if (pk.next()) {
                    idcompra = pk.getString("idcompra");
                }
            }

            /* INSERTAMOS EL DETALLE DE LA COMPRA */
            String insertDetalle = "INSERT INTO detalle_compras(idcompra, idproducto, cantidad, precio) "
                    + "VALUES ('" + idcompra + "','" + codproducto + "','" + cantidad + "','" + precio + "')";
            st.executeUpdate(insertDetalle);

            /* ACTUALIZAMOS EL STOCK DEL PRODUCTO */
            String updateStock = "UPDATE productos "
                    + "SET stock = stock + " + cantidad + " "
                    + "WHERE idproducto = '" + codproducto + "'";
            st.executeUpdate(updateStock);

            out.println("Compra y stock actualizados correctamente.");

        } catch (Exception e) {
            out.println("Error PSQL: " + e);
        }
    }
    if (request.getParameter("listar").equals("mostrardetalle")) {
        try {
            Statement st = null;
            ResultSet rs = null;
            ResultSet pk = null;
            st = conn.createStatement();
            rs = st.executeQuery("select idcompra from compras where estado='Pendiente';");
            rs.next();
            pk = st.executeQuery("SELECT dt.iddetalle_compra,p.nombre AS producto_nombre,dt.precio,dt.cantidad FROM detalle_compras AS dt JOIN productos AS p ON dt.idproducto = p.idproducto  and dt.idcompra=" + rs.getString(1));
            while (pk.next()) {
                String precio = pk.getString(3);
                String cantidad = pk.getString(4);
                Integer precio1 = Integer.parseInt(precio);
                Integer cantidad1 = Integer.parseInt(cantidad);
                int calcular = precio1 * cantidad1;
%>
<tr>
    <td>
        <i class="fa fa-trash" data-toggle="modal" data-target="#exampleModal" style="color:blue" onclick="$('#pkdelete').val(<% out.print(pk.getString(1));%>)"></i></td>
    <td><% out.print(pk.getString(2));%></td>
    <td><%out.print(pk.getString(3));%></td>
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
            rs = st.executeQuery("select idcompra from compras where estado='Pendiente';");
            rs.next();
            pk = st.executeQuery("select dt.iddetalle_compra,p.nombre,dt.precio,dt.cantidad from detalle_compras dt, productos p where dt.idproducto=p.idproducto and dt.idcompra=" + rs.getString(1));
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
            st.executeUpdate("delete from detalle_compras where iddetalle_compra=" + pkid + "");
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
            rs = st.executeQuery("select idcompra from compras where estado='Pendiente';");
            rs.next();
            st.executeUpdate("update compras set estado ='Cancelado' where idcompra =" + rs.getString(1) + "");
            //out.println("<div class='alert alert-success' role='alert'>Datos modificados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }
    }
    if (request.getParameter("listar").equals("finalizar")) {
        /*out.print(request.getParameter("total"));
        String totgral = request.getParameter("total");
        Integer totgral1 = Integer.parseInt(totgral);*/

        Statement st = null;
        ResultSet rs = null;

        try {
            st = conn.createStatement();
            rs = st.executeQuery("select idcompra from compras where estado='Pendiente';");
            rs.next();
            st.executeUpdate("update compras set estado ='Finalizado', total=" + request.getParameter("total") + " where idcompra =" + rs.getString(1) + "");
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

            pk = st.executeQuery("select c.idcompra, to_char(c.fecha,'dd/mm/YYYY') as fecha, p.nombre, c.total from compras c,proveedores p where c.idproveedor = p.idproveedor and c.estado='Finalizado';");
            while (pk.next()) {

%>
<tr>

    <td> <%out.print(pk.getString(1));%></td>
    <td><% out.print(pk.getString(2));%></td>
    <td><% out.print(pk.getString(3));%></td>
    <td><% out.print("Gs. "+pk.getString(4));%></td>
    <td>
        <i class="fa fa-trash" data-toggle="modal" data-target="#exampleModal" style="color:blue" onclick="$('#pkdelete').val(<% out.print(pk.getString(1));%>)"></i>
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Compra_reporte.jsp?param=<%= pk.getString(1)%>', '_blank')">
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

            st.executeUpdate("update compras set estado ='Anulado' where idcompra =" + request.getParameter("pkd") + "");
            //out.println("<div class='alert alert-success' role='alert'>Datos modificados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }
    }
%>