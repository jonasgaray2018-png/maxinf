<%@include file="conexion.jsp" %>

<%    HttpSession sesion = request.getSession();
    if (request.getParameter("listar").equals("cargar")) {
        /*DATOS PARA LA CABECERA*/
        String codcliente = request.getParameter("codcliente");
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
            /*VAMOS A CONSULTAR SI HAY UN ESTADO PENDIENTE EN LA CABECERA*/
            rs = st.executeQuery("SELECT idventa FROM ventas where estado='Pendiente' ;");
            if (rs.next()) {
                //out.println("existe una cabecera");
                try {
                    st.executeUpdate("insert into detalle_venta(idventa,idproducto,cantidad,precio)values('" + rs.getString(1) + "','" + codproducto + "','" + cantidad + "','" + precio + "')");
                } catch (Exception e) {
                    out.println("error PSQL" + e);
                }
            } else {
                //out.println("no existe una cabecera");
                try {
                    st.executeUpdate("insert into ventas(fecha,idcliente)values('" + fecharegistro + "','" + codcliente + "')");
                    /*VAMOS A CONSULTAR SI HAY UN ESTADO PENDIENTE EN LA CABECERA*/
                    pk = st.executeQuery("SELECT idventa FROM ventas where estado='Pendiente' ;");
                    pk.next();
                    st.executeUpdate("insert into detalle_venta(idventa,idproducto,cantidad,precio)values('" + pk.getString(1) + "','" + codproducto + "','" + cantidad + "','" + precio + "')");

                } catch (Exception e) {
                    out.println("error PSQL" + e);
                }
            }
        } catch (Exception e) {
            out.println("error PSQL" + e);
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
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Venta_reporte.jsp?param=<%= rs.getString(1) %>', '_blank')">
            <i class="fas fa-print"></i>
        </button>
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

            pk = st.executeQuery("select v.idventa, to_char(v.fecha,'dd/mm/YYYY'), c.nombre, v.total from ventas v,clientes c where v.idcliente = c.idcliente and v.estado='Finalizado';");
            while (pk.next()) {

%>
<tr>

    <td> <%out.print(pk.getString(1));%></td>
    <td><% out.print(pk.getString(2));%></td>
    <td><% out.print(pk.getString(3));%></td>
    <td><% out.print(pk.getString(4));%></td>
    <td>
        <i class="fa fa-trash" data-toggle="modal" data-target="#exampleModal" style="color:blue" onclick="$('#pkdelete').val(<% out.print(pk.getString(1));%>)"></i></td>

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
