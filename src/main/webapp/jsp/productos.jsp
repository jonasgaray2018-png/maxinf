<%@include file="conexion.jsp" %>

<%    
    String listar = request.getParameter("listar");
    String responseMessage = "";

     // BLOQUE PARA COMBOBOX DE PROVEEDOR
    /*if ("buscarproveedor".equals(listar)) {
        try {
            Statement st = conn.createStatement();
            ResultSet rs = st.executeQuery("SELECT idproveedor, nombre FROM proveedores ORDER BY idproveedor");

            while (rs.next()) {
                out.println("<option value='" + rs.getString("idproveedor") + "'>" + rs.getString("nombre") + "</option>");
            }
        } catch (Exception e) {
            out.println("<option>Error al cargar proveedores</option>");
        }
        return; // Terminamos aquí porque esta parte es solo para llenar el ComboBox
    }*/
    
    if ("listar".equals(listar)) {
        try (Statement st = conn.createStatement(); 
        ResultSet rs = st.executeQuery("SELECT idproducto, nombre, descripcion, precio_compra, precio_venta, stock, ROUND(((precio_venta - precio_compra) / CAST(precio_compra AS DECIMAL(10,2))) * 100, 2) AS ganancia_porcentaje FROM productos;")) {
%>
<%
    while (rs.next()) {
%>
<tr>
    <td><% out.print(rs.getString(1)); %></td>
    <td><% out.print(rs.getString(2)); %></td>
    <td><% out.print(rs.getString(3)); %></td>
    <td><% out.print("Gs. "+rs.getString(4)); %></td>
    <td><% out.print("Gs. "+rs.getString(5)); %></td>
    <td><% out.print(rs.getString(6)); %></td>
    <td><% out.print(rs.getString(7)+" %"); %></td>
    <td>
        <i class="fa fa-edit" style="color:green" data-bs-toggle="modal" data-bs-target="#exampleModal1" onclick="rellenarjs('<% out.print(rs.getString(1)); %>', '<% out.print(rs.getString(2)); %>', '<% out.print(rs.getString(3)); %>', '<% out.print(rs.getString(4)); %>', '<% out.print(rs.getString(5)); %>', '<% out.print(rs.getString(6)); %>')"></i>
        <i class="fa fa-trash" style="color:red" data-bs-toggle="modal" data-bs-target="#exampleModal" onclick="$('#iedit').val('<% out.print(rs.getString(1)); %>')"></i>
        <button class="btn btn-success btn-add" onclick="window.open('reportesVista/Productos.jsp?param=<%= rs.getString(1) %>', '_blank')">
                            <i class="fas fa-print"></i></button>
    </td>        
</tr>
<%
        }
    } catch (Exception e) {
        responseMessage = "Error PSQL: " + e.getMessage();
    }
} else if (request.getParameter("listar").equals("cargar")) {
    String nombre = request.getParameter("nombre");
    String descripcion = request.getParameter("descripcion");
    String precio_compra = request.getParameter("precio_compra");
    String precio_venta = request.getParameter("precio_venta");
    String stock = request.getParameter("stock");

    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from productos where nombre = '" + nombre + "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen</div>");
        } else {
            try {
                String idproveedor = request.getParameter("idproveedor"); // Añadir esta línea

                // Cambiar esta consulta:
                query = "INSERT INTO productos(nombre, descripcion, precio_compra, precio_venta, stock, idproveedor) " +
                        "VALUES ('" + nombre + "','" + descripcion + "','" + precio_compra + "','" + precio_venta + "','" + stock + "','" + idproveedor + "')";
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
    String descripcion = request.getParameter("descripcion");
    String precio_compra = request.getParameter("precio_compra");
    String precio_venta = request.getParameter("precio_venta");
    String stock = request.getParameter("stock");
    String pkid = request.getParameter("pkid");
    try {
        Statement st = conn.createStatement();
        String query = "SELECT * from productos where nombre = '" + nombre + "' and  idproducto!='" + pkid + "'";
        ResultSet rs = st.executeQuery(query);

        if (rs.next()) {
            // El departamento ya existe
            out.println("<div class='alert alert-danger' role='alert'>Los datos ya existen existen</div>");
        } else {
            try {
                String idproveedor = request.getParameter("idproveedor"); // Añadir esta línea

                // Cambiar esta consulta:
                query = "UPDATE productos SET nombre = '" + nombre + "', descripcion = '" + descripcion + "', precio_compra = '" + precio_compra + "', precio_venta = '" + precio_venta + "', stock='" + stock + "', idproveedor='" + idproveedor + "' WHERE idproducto = '" + pkid + "'";
                int filasAfectadas = st.executeUpdate(query);

                if (filasAfectadas > 0) {
                    // Datos insertados correctamente
                    out.println("<div class='alert alert-success' role='alert'>Datos modificados correctamente</div>");
                } else {
                    // Error al insertar los datos
                    out.println("<div class='alert alert-danger' role='alert'>Error al modificar los datos</div>");
                }
            } catch (Exception e) {
                out.println("error PSQL " + e.getMessage());
            }
        }
    } catch (Exception e) {
        out.println("error PSQL " + e.getMessage());
    }
} else if (request.getParameter("listar").equals("eliminar")) {
    String pkid = request.getParameter("pk");

    try {
        Statement st = null;
        st = conn.createStatement();
        st.executeUpdate("delete from productos where idproducto ='" + pkid + "'");
        //setTimeout(function () {
        out.println("<div class='alert alert-success' role='alert'>Datos eliminados correctamente</div>");
        //}, 2000);

    } catch (Exception e) {
        out.println("<div class='alert alert-danger' role='alert'>Los datos son utilizados en otra tabla</div>");
    }
} else if (request.getParameter("listar").equals("listarp")) {
    try {
        Statement st = null;
        ResultSet rs1 = null;
        st = conn.createStatement();
        rs1 = st.executeQuery("SELECT * FROM proveedores;");
        while (rs1.next()) {
            %>
            <tr>
                <td><% out.print(rs1.getString(1)); %></td>
                <td><% out.print(rs1.getString(2)); %></td>
                <td><i class="fa fa-check" style="color:green" data-bs-toggle="modal" data-bs-target="#exampleModal1" onclick="rellenarjsp('<% out.print(rs1.getString(1)); %>', '<% out.print(rs1.getString(2)); %>')"></i></td>
            </tr>
            <%
        }
    } catch (Exception e) {
        out.println("error PSQL " + e);
    }
}
%>
