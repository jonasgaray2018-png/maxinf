<%@include file="conexion.jsp" %>

<%    HttpSession sesion = request.getSession();
    if (request.getParameter("listar").equals("cargar")) {
        /* DATOS DEL FORMULARIO */
        String motivo = request.getParameter("motivo");
        String fecha = request.getParameter("fecharegistro");
        String idproducto = request.getParameter("codproducto");
        String stock = request.getParameter("stock");
        String stock_nuevo = request.getParameter("stock_nuevo");

        int stockActual = Integer.parseInt(stock);
        int stockNuevo = Integer.parseInt(stock_nuevo);
        int diferencia = stockNuevo - stockActual;

        HttpSession ses = request.getSession();
        String idusuario = (String) ses.getAttribute("id");

        if (idusuario == null) {
            out.print("ERROR: Sesión expirada. Vuelva a iniciar sesión.");
            return;
        }// CAMBIA SEGÚN TU LOGIN

        try {
            Statement st = conn.createStatement();
            ResultSet rs;

            /**
             * 1) BUSCAR SI YA EXISTE CABECERA PENDIENTE *
             */
            rs = st.executeQuery("SELECT idajuste FROM ajuste_inventario WHERE estado='Pendiente'");

            String idajuste = null;

            if (rs.next()) {
                idajuste = rs.getString("idajuste");

            } else {

                /**
                 * 2) CREAR CABECERA NUEVA *
                 */
                st.executeUpdate(
                        "INSERT INTO ajuste_inventario(motivo, fecha, idusuario, estado) "
                        + "VALUES ('" + motivo + "', '" + fecha + "', '" + idusuario + "', 'Pendiente')"
                );

                /**
                 * 3) OBTENER ID DE LA CABECERA *
                 */
                rs = st.executeQuery("SELECT idajuste FROM ajuste_inventario ORDER BY idajuste DESC LIMIT 1");
                rs.next();
                idajuste = rs.getString("idajuste");
            }

            /**
             * 4) INSERTAR EL DETALLE *
             */
            st.executeUpdate(
                    "INSERT INTO detalle_ajuste_inventario(idajuste, idproducto, stock_anterior, stock_nuevo, diferencia) "
                    + "VALUES ('" + idajuste + "', '" + idproducto + "', '" + stockActual + "', '" + stockNuevo + "', '" + diferencia + "')"
            );

            out.println("DETALLE AGREGADO");

        } catch (Exception e) {
            out.println("ERROR SQL: " + e);
        }
    }
    if ("mostrardetalle".equals(request.getParameter("listar"))) {

        try {
            Statement st = conn.createStatement();

            /* 1. Obtener el ID del ajuste pendiente */
            ResultSet rs = st.executeQuery(
                    "SELECT idajuste FROM ajuste_inventario WHERE estado = 'Pendiente' LIMIT 1;"
            );

            if (!rs.next()) {
                out.println("<tr><td colspan='5' style='color:red;'>No existe un ajuste pendiente.</td></tr>");
                return;
            }

            String idAjuste = rs.getString("idajuste");

            /* 2. Obtener los detalles */
            ResultSet pk = st.executeQuery(
                    "SELECT dt.iddetalle, p.nombre, dt.stock_anterior, dt.stock_nuevo "
                    + "FROM detalle_ajuste_inventario dt "
                    + "JOIN productos p ON dt.idproducto = p.idproducto "
                    + "WHERE dt.idajuste = " + idAjuste
            );

            boolean tieneDatos = false;

            while (pk.next()) {
                tieneDatos = true;

                int stockAnterior = pk.getInt("stock_anterior");
                int stockNuevo = pk.getInt("stock_nuevo");
                int diferencia = stockNuevo - stockAnterior;
%>

<tr>
    <td>
        <i class="fa fa-trash"
           style="color:blue; cursor:pointer;"
           data-toggle="modal"
           data-target="#exampleModal"
           onclick="$('#pkdelete').val('<%= pk.getString("iddetalle")%>')">
        </i>
    </td>

    <td><%= pk.getString("nombre")%></td>
    <td><%= stockAnterior%></td>
    <td><%= stockNuevo%></td>

    <!-- Diferencia con color según sea positivo o negativo -->
    <td style="font-weight:bold; color:<%= (diferencia < 0 ? "red" : "green")%>;">
        <%= diferencia%>
    </td>
</tr>

<%
    } // fin while

    if (!tieneDatos) {
%>
<tr>
    <td colspan="5" style="color:red;">No se encontraron productos en este ajuste.</td>
</tr>
<%
            }

        } catch (Exception e) {
            out.println("<tr><td colspan='5' style='color:red;'>Error PSQL: " + e + "</td></tr>");
        }
    }
    if (request.getParameter("listar").equals("eliminardetalle")) {

        String pkid = request.getParameter("pkd");

        try {
            Statement st = conn.createStatement();
            st.executeUpdate("DELETE FROM detalle_ajuste_inventario WHERE iddetalle = " + pkid);
        } catch (Exception e) {
            out.println("error PSQL: " + e);
        }
    }
    if (request.getParameter("listar").equals("cancelar")) {

        try {
            Statement st = conn.createStatement();
            ResultSet rs = st.executeQuery(
                    "SELECT idajuste FROM ajuste_inventario WHERE estado='Pendiente'"
            );

            if (rs.next()) {
                st.executeUpdate(
                        "UPDATE ajuste_inventario SET estado='Cancelado' WHERE idajuste=" + rs.getString(1)
                );
            }

        } catch (Exception e) {
            out.println("error PSQL: " + e);
        }
    }
    if ("finalizar".equals(request.getParameter("listar"))) {
        try {
            // Buscar el ajuste pendiente
            PreparedStatement psAjuste = conn.prepareStatement(
                    "SELECT idajuste FROM ajuste_inventario WHERE estado='Pendiente'"
            );
            ResultSet rs = psAjuste.executeQuery();

            if (!rs.next()) {
                out.print("ERROR: No hay ajuste pendiente.");
                return;
            }

            String idAjuste = rs.getString(1);
            rs.close();
            psAjuste.close();

            // Obtener los detalles del ajuste
            PreparedStatement psDetalle = conn.prepareStatement(
                    "SELECT idproducto, stock_nuevo FROM detalle_ajuste_inventario WHERE idajuste=?"
            );

// AQUÍ ESTABA EL ERROR
            psDetalle.setInt(1, Integer.parseInt(idAjuste));

            ResultSet det = psDetalle.executeQuery();

// Update del stock
            PreparedStatement psUpdate = conn.prepareStatement(
                    "UPDATE productos SET stock=? WHERE idproducto=?"
            );

            while (det.next()) {
                psUpdate.setInt(1, det.getInt("stock_nuevo"));
                psUpdate.setInt(2, det.getInt("idproducto"));
                psUpdate.executeUpdate();
            }

            det.close();
            psDetalle.close();
            psUpdate.close();

            // Finalizar el ajuste
            PreparedStatement psFinal = conn.prepareStatement(
                    "UPDATE ajuste_inventario SET estado='Finalizado' WHERE idajuste=?"
            );
            psFinal.setInt(1, Integer.parseInt(idAjuste));
            psFinal.executeUpdate();
            psFinal.close();

            out.print("OK");

        } catch (Exception e) {
            out.print("ERROR PSQL: " + e.getMessage());
            e.printStackTrace();
        }
    }
    if (request.getParameter("listar").equals("mostrarinventario")) {
        try {
            Statement st = null;
            ResultSet rs = null;
            ResultSet pk = null;
            st = conn.createStatement();

            pk = st.executeQuery("select t.idajuste,t.motivo,TO_CHAR(t.fecha, 'DD/MM/YYYY HH24:MI') AS fecha,u.nombre from ajuste_inventario t inner join usuarios u on t.idusuario=u.idusuario WHERE T.estado='Finalizado' order by t.idajuste desc;");
            while (pk.next()) {

%>
<tr>

    <td><% out.print(pk.getString(1));%></td>
    <td><% out.print(pk.getString(2));%></td>
    <td><% out.print(pk.getString(3));%></td>
    <td><% out.print(pk.getString(4));%></td>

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

    if (request.getParameter("listar").equals("anularinventarios")) {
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
    } else %>

<%  if (request.getParameter("listar").equals("buscarproducto")) {
    try {

        Statement st = null;
        ResultSet rs = null;
        st = conn.createStatement();
        rs = st.executeQuery("SELECT * FROM productos order by idproducto");

%>  

<option value=""> seleccionar</option>

<%    while (rs.next()) {
%>

<option value="<% out.print(rs.getString(1));%>,<% out.print(rs.getString(6));%>"><% out.print(rs.getString(2));%></option>

<%}

        } catch (Exception e) {
            out.print("Error PSQL" + e);
        }
    }%>
