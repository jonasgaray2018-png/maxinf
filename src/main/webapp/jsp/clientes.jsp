<%@include file="conexion.jsp" %>

<%
String listar = request.getParameter("listar");
String responseMessage = "";

if ("listar".equals(listar)) {
    try (Statement st = conn.createStatement();
         ResultSet rs = st.executeQuery("select * from clientes;")) {
%>
<%
        while (rs.next()) {
%>
<tr>
    <td><% out.print(rs.getString(1)); %></td>
    <td><% out.print(rs.getString(2)); %></td>
    <td><% out.print(rs.getString(3)); %></td>
    <td><% out.print(rs.getString(4)); %></td>
    <td><% out.print(rs.getString(5)); %></td>
    <td>
        <i class="fa fa-edit" style="color:green" onclick="rellenarjs('<% out.print(rs.getString(1)); %>', '<% out.print(rs.getString(2)); %>', '<% out.print(rs.getString(3)); %>', '<% out.print(rs.getString(4)); %>', '<% out.print(rs.getString(5)); %>')"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val('<% out.print(rs.getString(1)); %>')"></i>
         <!-- Botón Imprimir (añadido) -->
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Clientes.jsp?param=<%= rs.getString(1) %>', '_blank')">
            <i class="fas fa-print"></i>
        </button>
    </td>       
</tr>
<%
        }
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if ("buscador".equals(listar)) {
    String buscador = request.getParameter("buscador");
    try (PreparedStatement ps = conn.prepareStatement("SELECT * FROM clientes WHERE nombre LIKE ? ORDER BY idcliente")) {
        ps.setString(1, "%" + buscador + "%");
        ResultSet rs = ps.executeQuery();
%>
<%
        while (rs.next()) {
%>
<tr>
    <td><%= rs.getString("idcliente") %></td>
    <td><%= rs.getString("nombre") %></td>
    <td><%= rs.getString("ci") %></td>
    <td><%= rs.getString("contacto") %></td>
    <td><%= rs.getString("direccion") %></td>
    <td>
        <i class="fa fa-edit" style="color:green" onclick="rellenarjs('<%= rs.getString("idcliente") %>', '<%= rs.getString("nombre") %>';)"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val('<%= rs.getString("idcliente") %>')"></i>
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Clientes.jsp?param=<%= rs.getString(1) %>', '_blank')">
            <i class="fas fa-print"></i>
        </button>
    </td>        
</tr>
<%
        }
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if (request.getParameter("listar").equals("cargar")) {
    String nombre = request.getParameter("nombre");
    String ci = request.getParameter("ci");
    String contacto = request.getParameter("contacto");
    String direccion = request.getParameter("direccion");
    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from clientes where ci= '" + ci+ "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>El cliente ya existe</div>");
        } else {
            try {
                query = "INSERT into clientes(nombre, ci, contacto, direccion) values ('" + nombre + "','" + ci + "','" + contacto + "','" + direccion + "')";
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
    String nombre = request.getParameter("nombre");
    String ci = request.getParameter("ci");
    String contacto = request.getParameter("contacto");
    String direccion = request.getParameter("direccion");
    String pkid = request.getParameter("pkid");
    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from clientes where nombre = '" + nombre + "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen</div>");
        } else {
            try {
                query = "update clientes set nombre='" + nombre + "',ci='" + ci + "',contacto='" + contacto + "',direccion='" + direccion + "' where idcliente= '" +pkid+ "'";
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
    try (PreparedStatement ps = conn.prepareStatement("DELETE FROM clientes WHERE idcliente = ?")) {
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
<%out.print(responseMessage);
%>
