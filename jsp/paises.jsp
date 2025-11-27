<%@include file="conexion.jsp" %>

<%
String listar = request.getParameter("listar");
String responseMessage = "";

if ("listar".equals(listar)) {
    try (Statement st = conn.createStatement();
         ResultSet rs = st.executeQuery("Select * from paises;")) {
%>
<%
        while (rs.next()) {
%>
<tr>
    <td><% out.print(rs.getString(1)); %></td>
    <td><% out.print(rs.getString(2)); %></td>
    <td>
        <i class="fa fa-edit" style="color:green" onclick="rellenarjs('<% out.print(rs.getString(1)); %>', '<% out.print(rs.getString(2)); %>')"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val('<% out.print(rs.getString(1)); %>')"></i>
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Pais.jsp?param=<%= rs.getString(1) %>', '_blank')">
                            <i class="fas fa-print"></i></button>
    </td>        
</tr>
<%
        }
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if ("buscador".equals(listar)) {
    String buscador = request.getParameter("buscador");
    try (PreparedStatement ps = conn.prepareStatement("SELECT * FROM paises WHERE nombre LIKE ? ORDER BY id")) {
        ps.setString(1, "%" + buscador + "%");
        ResultSet rs = ps.executeQuery();
%>
<%
        while (rs.next()) {
%>
<tr>
    <td><%= rs.getString("id") %></td>
    <td><%= rs.getString("nombre") %></td>
    <td>
        <i class="fa fa-edit" style="color:green" onclick="rellenarjs('<%= rs.getString("idpais") %>', '<%= rs.getString("nombre") %>';)"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val('<%= rs.getString("id") %>')"></i>
    </td>        
</tr>
<%
        }
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if (request.getParameter("listar").equals("cargar")) {
    String nombre = request.getParameter("nombre").toUpperCase();
    
    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from paises where nombre = '" + nombre + "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen</div>");
        } else {
            try {
                query = "INSERT into paises(nombre) values ('" + nombre + "')";
                int filasAfectadas = st.executeUpdate(query);
                
                if (filasAfectadas > 0) {
                    // Datos insertados correctamente
                    out.println("<div class='alert alert-success' role='alert'>Datos insertados correctamente</div>");
                } else {
                    // Error al insertar los datos
                    out.println("<div class='alert alert-danger' role='alert'>Error al insertar los datos</div>");
                }
            } catch (Exception e) {
                out.println("error PSQL " + e.getMessage());
            }
        }
    } catch (Exception e) {
        out.println("error PSQL " + e.getMessage());
    }
} else if (request.getParameter("listar").equals("modificar")) {
    String nombre = request.getParameter("nombre").toUpperCase();
    String pkid = request.getParameter("pkid");
    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from paises where nombre = '" + nombre + "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen</div>");
        } else {
            try {
                query = "update paises set nombre='" + nombre + "' where idpais= '" +pkid+ "'";
                int filasAfectadas = st.executeUpdate(query);
                
                if (filasAfectadas > 0) {
                    // Datos insertados correctamente
                    out.println("<div class='alert alert-success' role='alert'>Datos insertados correctamente</div>");
                } else {
                    // Error al insertar los datos
                    out.println("<div class='alert alert-danger' role='alert'>Error al insertar los datos</div>");
                }
            } catch (Exception e) {
                out.println("error PSQL " + e.getMessage());
            }
        }
    } catch (Exception e) {
        out.println("error PSQL " + e.getMessage());
    }
} else if ("eliminar".equals(listar)) {
    String pkid = request.getParameter("pk");
    try (PreparedStatement ps = conn.prepareStatement("DELETE FROM paises WHERE idpais = ?")) {
        ps.setInt(1, Integer.parseInt(pkid));
        ps.executeUpdate();
        responseMessage = "<div class='alert alert-success' role='alert'>Datos eliminados correctamente</div>";
    } catch (Exception e) {
                out.println("error PSQL " + e.getMessage());
            }
}else if (request.getParameter("listar").equals("listarp")) {
    try {
        Statement st = null;
        ResultSet rs = null;
        st = conn.createStatement();
        rs = st.executeQuery("SELECT * from rol;");
        while (rs.next()) {
%>
<tr>
    <td><% out.print(rs.getString(1)); %></td>
    <td><% out.print(rs.getString(2)); %></td>
    <td><i class="fa fa-check" style="color:green" data-bs-toggle="modal" data-bs-target="#exampleModal1" onclick="rellenarjsp('<% out.print(rs.getString(1)); %>', '<% out.print(rs.getString(2)); %>')"></i></td>
</tr>
<%
        }
    } catch (Exception e) {
        out.println("error PSQL " + e);
    }
}
%>
out.print(responseMessage);
%>
