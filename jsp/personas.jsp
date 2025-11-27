<%@include file="conexion.jsp" %>

<%  if (request.getParameter("listar").equals("listar")) {
        try {

            Statement st = null;
            ResultSet rs = null;
            st = conn.createStatement();
            rs = st.executeQuery("SELECT * FROM personas order by id");
            while (rs.next()) {
%>  
<tr>
    <td><% out.print(rs.getString(1));%></td>
    <td><% out.print(rs.getString(2));%></td>
    <td><% out.print(rs.getString(3));%></td>
    <td><i class="fa fa-edit" style="color:green" onclick="rellenarjs('<% out.print(rs.getString(1));%>', '<% out.print(rs.getString(2));%>', '<% out.print(rs.getString(3));%>')"></i>
        <i class="fa fa-trash" style="color:red"  data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val(<% out.print(rs.getString(1));%>)"></i>
    </td>        
</tr>
<%}

        } catch (Exception e) {
            out.print("Error PSQL" + e);
        }
    } else if (request.getParameter("listar").equals("cargar")) {
        String nombre = request.getParameter("nombre");
        String ci = request.getParameter("ci");
        try {
            Statement st = null;
            st = conn.createStatement();
            st.executeUpdate("insert into personas(nombre,ci)values('" + nombre + "','" + ci + "')");
            out.println("<div class='alert-succces' role='alert'>Datos insertados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }

    } else if (request.getParameter("listar").equals("modificar")) {
        String nombre = request.getParameter("nombre");
        String ci = request.getParameter("ci");
        String pkid = request.getParameter("pkid");
        try {
            Statement st = null;
            st = conn.createStatement();
            st.executeUpdate("update personas set nombre ='" + nombre + "' , ci ='" + ci + "' where id = "+pkid+"");
            out.println("<div class='alert-succces' role='alert'>Datos modificados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }

    } else if (request.getParameter("listar").equals("eliminar")) {
        String pkid = request.getParameter("pk");
        try {
            Statement st = null;
            st = conn.createStatement();
            st.executeUpdate("delete from personas where id = "+pkid+"");
            out.println("<div class='alert-succces' role='alert'>Datos eliminados correctamente</div>");
        } catch (Exception e) {
            out.println("error PSQL" + e);
        }

    }

%> 
desde aca
 <%@include file="conexion.jsp" %>
  
<% 
String listar = request.getParameter("listar");
String responseMessage = "";

if ("listar".equals(listar)) {
    try (Statement st = conn.createStatement();
         ResultSet rs = st.executeQuery("SELECT * FROM metas ORDER BY id")) {
%>
<%
        while (rs.next()) {
%>  
<tr>
    <td><%= rs.getString("id") %></td>
    <td><%= rs.getString("descripcion") %></td>
    <td><%= rs.getString("monto") %></td>
    <td><%= rs.getString("fecha_inicio") %></td>
    <td><%= rs.getString("fecha_final") %></td>
    <td><%= rs.getString("idusuarios") %></td>
    <td>
        <i class="fa fa-edit" style="color:green" onclick="rellenarjs('<%= rs.getString("id") %>', '<%= rs.getString("descripcion") %>', '<%= rs.getString("monto") %>', '<%= rs.getString("fecha_inicio") %>', '<%= rs.getString("fecha_final") %>', '<%= rs.getString("idusuarios") %>')"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#idedit').val('<%= rs.getString("id") %>')"></i>
    </td>        
</tr>
<%
        }
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if ("cargar".equals(listar)) {
    String descripcion = request.getParameter("descripcion");
    String monto = request.getParameter("monto");
    String fecha_inicio = request.getParameter("fecha_inicio");
    String fecha_final = request.getParameter("fecha_final");
    String idusuarios = request.getParameter("idusuarios");
    try (PreparedStatement ps = conn.prepareStatement("INSERT INTO metas(descripcion, monto, fecha_inicio, fecha_final, idusuarios) VALUES(?, ?, ?, ?, ?)")) {
         ps.setString(1, descripcion);
         ps.setString(2, monto);
         ps.setString(3, fecha_inicio);
         ps.setString(4, fecha_final);
         ps.setString(5, idusuarios);
         ps.executeUpdate();
         responseMessage = "<div class='alert alert-success' role='alert'>Datos insertados correctamente</div>";
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if ("modificar".equals(listar)) {
    String descripcion = request.getParameter("descripcion");
    String monto = request.getParameter("monto");
    String fecha_inicio = request.getParameter("fecha_inicio");
    String fecha_final = request.getParameter("fecha_final");
    String idusuarios = request.getParameter("idusuarios");
    String pkid = request.getParameter("pkid");
try (PreparedStatement ps = conn.prepareStatement("UPDATE metas SET descripcion = ?, monto = ?, fecha_inicio = ?, fecha_final = ?, idusuarios= ?  WHERE id = ?")) {
     ps.setString(1, descripcion);
     ps.setString(2, monto);
     ps.setString(3, fecha_inicio);
     ps.setString(4, fecha_final);
     ps.setString(5, idusuarios);
     ps.setInt(6, Integer.parseInt(pkid));
     ps.executeUpdate();
     responseMessage = "<div class='alert alert-success' role='alert'>Datos modificados correctamente</div>";
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if ("eliminar".equals(listar)) {
    String pkid = request.getParameter("pk");
    try (PreparedStatement ps = conn.prepareStatement("DELETE FROM metas WHERE id = ?")) {
        ps.setInt(1, Integer.parseInt(pkid));
        ps.executeUpdate();
        responseMessage = "<div class='alert alert-success' role='alert'>Datos eliminados correctamente</div>";
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
}
out.print(responseMessage);
%> 
 