<%@include file="conexion.jsp" %>

<%
    String listar = request.getParameter("listar");
    if (listar != null) {
        if (listar.equals("listar")) {
            try {
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM contactos ORDER BY id");
                while (rs.next()) {
%>  
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("nombre") %></td>
    <td><%= rs.getString("empresa") %></td>
    <td><%= rs.getString("cargo") %></td>
    <td><%= rs.getString("telefono") %></td>
    <td><%= rs.getInt("idusuarios") %></td>
    <td>
        <i class="fa fa-edit" style="color:green" onclick="rellenarjs('<%= rs.getInt("id") %>', '<%= rs.getString("nombre") %>', '<%= rs.getString("empresa") %>', '<%= rs.getString("cargo") %>', '<%= rs.getString("telefono") %>', '<%= rs.getInt("idusuarios") %>')"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val('<%= rs.getInt("id") %>')"></i>
    </td>        
</tr>
<%
                }
            } catch (Exception e) {
                out.print("Error PSQL: " + e);
            }
        } else if (listar.equals("cargar")) {
            String nombre = request.getParameter("nombre");
            String empresa = request.getParameter("empresa");
            String cargo = request.getParameter("cargo");
            String telefono = request.getParameter("telefono");
            String idusuarios = request.getParameter("idusuarios");
            try {
                Statement st = conn.createStatement();
                st.executeUpdate("INSERT INTO contactos (nombre, empresa, cargo, telefono, idusuarios) VALUES ('" + nombre + "', '" + empresa + "', '" + cargo + "', '" + telefono + "', '" + idusuarios + "')");
                out.println("<div class='alert-success' role='alert'>Datos insertados correctamente</div>");
            } catch (Exception e) {
                out.println("Error PSQL: " + e);
            }
        } else if (listar.equals("modificar")) {
            String nombre = request.getParameter("nombre");
            String empresa = request.getParameter("empresa");
            String cargo = request.getParameter("cargo");
            String telefono = request.getParameter("telefono");
            String idusuarios = request.getParameter("idusuarios");
            String pkid = request.getParameter("pkid");
            try {
                Statement st = conn.createStatement();
                st.executeUpdate("UPDATE contactos SET nombre ='" + nombre + "', empresa ='" + empresa + "', cargo ='" + cargo + "', telefono ='" + telefono + "', idusuarios ='" + idusuarios + "' WHERE id = " + pkid);
                out.println("<div class='alert-success' role='alert'>Datos modificados correctamente</div>");
            } catch (Exception e) {
                out.println("Error PSQL: " + e);
            }
        } else if (listar.equals("eliminar")) {
            String pkid = request.getParameter("pk");
            try {
                Statement st = conn.createStatement();
                st.executeUpdate("DELETE FROM contactos WHERE id = " + pkid);
                out.println("<div class='alert-success' role='alert'>Datos eliminados correctamente</div>");
            } catch (Exception e) {
                out.println("Error PSQL: " + e);
            }
        }
    }
%>
