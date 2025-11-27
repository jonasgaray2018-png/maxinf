<%@include file="conexion.jsp" %>

<%    
    String listar = request.getParameter("listar");
    String responseMessage = "";

    if ("listar".equals(listar)) {
        try (Statement st = conn.createStatement(); 
        ResultSet rs = st.executeQuery("select p.idproveedor,p.nombre,p.ruc,p.direccion,p.telefono,r.nombre, r.idpais from proveedores p, paises r where p.idpais=r.idpais order by idproveedor;")) {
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
        <i class="fa fa-edit" style="color:green" data-bs-toggle="modal" data-bs-target="#exampleModal1" onclick="rellenarjs('<% out.print(rs.getString(1)); %>', '<% out.print(rs.getString(2)); %>', '<% out.print(rs.getString(3)); %>', '<% out.print(rs.getString(4)); %>', '<% out.print(rs.getString(5)); %>', '<% out.print(rs.getString(6)); %>','<% out.print(rs.getString(7)); %>')"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#iedit').val('<% out.print(rs.getString(1)); %>')"></i>
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Proveedores.jsp?param=<%= rs.getString(1) %>', '_blank')">
                            <i class="fas fa-print"></i></button>
    </td>        
</tr>
<%
        }
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if (request.getParameter("listar").equals("cargar")) {
    String nombre = request.getParameter("nombre").toUpperCase();
    String ruc = request.getParameter("ruc").toUpperCase();
    String direccion = request.getParameter("direccion").toUpperCase();
    String telefono = request.getParameter("telefono").toUpperCase();
    String idpais = request.getParameter("idpais").toUpperCase();

    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from proveedores where nombre = '" + nombre + "' AND ruc = '" + ruc + "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen</div>");
        } else {
            try {
                query = "INSERT into proveedores(nombre, ruc, direccion, telefono, idpais) values ('" + nombre + "', '" + ruc + "', '" + direccion + "', '" + telefono + "', '" + idpais + "')";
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
    String ruc = request.getParameter("ruc").toUpperCase();
    String telefono = request.getParameter("telefono").toUpperCase();
    String direccion = request.getParameter("direccion").toUpperCase();
    String idpais = request.getParameter("idpais");
    String pkid = request.getParameter("pkid");
    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from proveedores where nombre = '" + nombre + "' AND ruc = '" + ruc + "' and idproveedor!='" +pkid+ "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen existen</div>");
        } else {
            try {
                query = "update proveedores set nombre='" + nombre + "', ruc='" + ruc + "', telefono='" + telefono + "', direccion='" + direccion + "', idpais='" + idpais + "' where idproveedor= '"+pkid+"'";
                
                int filasAfectadas = st.executeUpdate(query);

                if (filasAfectadas > 0) {
                    // Datos insertados correctamente
                    out.println("<div class='alert alert-success' role='alert'>Datos modificados correctamente</div>");
                } else {
                    // Error al insertar los datos
                    out.println("<div class='alert alert-danger' role='alert'>Error al modificar los datos</div>");
                }
            } catch (Exception e) {
                out.println("error PSQL1: " + e.getMessage());
            }
        }
    } catch (Exception e) {
        out.println("error PSQL2 " + e.getMessage());
    }
} else if (request.getParameter("listar").equals("eliminar")) {
    String pkid = request.getParameter("pk");

    try {
        Statement st = null;
        st = conn.createStatement();
        st.executeUpdate("delete from proveedores where idproveedor ='" + pkid + "'");
        //setTimeout(function () {
        out.println("<div class='alert alert-success' role='alert'>Datos eliminados correctamente</div>");
        //}, 2000);

    } catch (Exception e) {
        out.println("<div class='alert alert-danger' role='alert'>Los datos son utilizados en otra tabla</div>");
    }
} else if (request.getParameter("listar").equals("listarp")) {
    try {
        Statement st = null;
        ResultSet rs = null;
        st = conn.createStatement();
        rs = st.executeQuery("SELECT * from paises;");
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