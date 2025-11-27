<%@include file="conexion.jsp" %>

<%
String listar = request.getParameter("listar");
String responseMessage = "";

if ("listar".equals(listar)) {
    try (Statement st = conn.createStatement();
         ResultSet rs = st.executeQuery("SELECT u.idusuario,u.nombre,u.ci,u.clave,u.estado,r.nombre FROM usuarios u,rol r where u.idrol=r.idrol ORDER BY idusuario;")) {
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
    <td><% out.print(rs.getString(6)); %></td>
    <td>
        <i class="fa fa-edit" style="color:green" onclick="rellenarjs('<% out.print(rs.getString(1)); %>', '<% out.print(rs.getString(2)); %>', '<% out.print(rs.getString(3)); %>', '<% out.print(rs.getString(4)); %>', '<% out.print(rs.getString(5)); %>')"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val('<% out.print(rs.getString(1)); %>')"></i>
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Usuarios.jsp?param=<%= rs.getString(1) %>', '_blank')">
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
    try (PreparedStatement ps = conn.prepareStatement("SELECT * FROM usuarios WHERE nombre LIKE ? ORDER BY id")) {
        ps.setString(1, "%" + buscador + "%");
        ResultSet rs = ps.executeQuery();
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
    <td><% out.print(rs.getString(6)); %></td>
    <td>
        <i class="fa fa-edit" style="color:green" onclick="rellenarjs('<% out.print(rs.getString(1)); %>', '<% out.print(rs.getString(2)); %>', '<% out.print(rs.getString(3)); %>', '<% out.print(rs.getString(4)); %>', '<% out.print(rs.getString(5)); %>')"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val('<% out.print(rs.getString(1)); %>')"></i>
    </td>         
</tr>
<%
        }
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if (request.getParameter("listar").equals("cargar")) {
    String nombre = request.getParameter("nombre").toUpperCase();
    String ci = request.getParameter("ci").toUpperCase();
    String clave = request.getParameter("clave").toUpperCase();
    String estado = request.getParameter("estado").toUpperCase();
    String idrol = request.getParameter("idrol").toUpperCase();
    
    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from usuarios where nombre = '" + nombre + "' AND ci = '" + ci + "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen</div>");
        } else {
            try {
                query = "INSERT into usuarios(nombre, ci, clave, estado, idrol) values ('" + nombre + "', '" + ci + "', '" + clave + "', '" + estado + "', '" + idrol + "')";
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
    String ci = request.getParameter("ci").toUpperCase();
    String clave = request.getParameter("clave").toUpperCase();
    String estado = request.getParameter("estado").toUpperCase();
    String idrol = request.getParameter("idrol").toUpperCase();
    String pkid = request.getParameter("pkid");
    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from usuarios where nombre = '" + nombre + "' AND ci = '" + ci + "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen</div>");
        } else {
            try {
                query = "update usuarios set nombre='" + nombre + "', ci='" + ci + "', clave='" + clave + "', estado='" + estado + "', idrol='" + idrol + "' where idusuario= '"+pkid+"'";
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
    try (PreparedStatement ps = conn.prepareStatement("DELETE FROM usuarios WHERE idusuario = ?")) {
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
