<%@include file="conexion.jsp"%>

<%  if (request.getParameter("listar").equals("buscarcliente")) {
        try {

            Statement st = null;
            ResultSet rs = null;
            st = conn.createStatement();
            rs = st.executeQuery("SELECT * FROM clientes order by idcliente");
            
%>  

<option value=""> seleccionar</option>

<%
    while (rs.next()) {
%>

<option value="<% out.print(rs.getString(1));%>,<% out.print(rs.getString(3));%>"><% out.print(rs.getString(2));%></option>

<%}

        } catch (Exception e) {
            out.print("Error PSQL" + e);
        }
  }else %>
  
  
  <%  if (request.getParameter("listar").equals("buscarproducto")) {
        try {

            Statement st = null;
            ResultSet rs = null;
            st = conn.createStatement();
            rs = st.executeQuery("SELECT * FROM productos order by idproducto");
            
%>  

<option value=""> seleccionar</option>

<%
    while (rs.next()) {
%>

<option value="<% out.print(rs.getString(1));%>,<% out.print(rs.getString(5));%>"><% out.print(rs.getString(2));%></option>

<%}

        } catch (Exception e) {
            out.print("Error PSQL" + e);
        }
  } else %>
  
<%  if (request.getParameter("listar").equals("buscarproveedor")) {
        try {

            Statement st = null;
            ResultSet rs = null;
            st = conn.createStatement();
            rs = st.executeQuery("SELECT * FROM proveedores order by idproveedor");
            
%>  

<option value=""> seleccionar</option>

<%
    while (rs.next()) {
%>

<option value="<% out.print(rs.getString(1));%>,<% out.print(rs.getString(3));%>"><% out.print(rs.getString(2));%></option>

<%}

        } catch (Exception e) {
            out.print("Error PSQL" + e);
        }
  } else %>
 
  <%  if (request.getParameter("listar").equals("buscarproductop")) {
        try {

            Statement st = null;
            ResultSet rs = null;
            st = conn.createStatement();
            rs = st.executeQuery("SELECT * FROM productos order by idproducto");
            
%>  

<option value=""> seleccionar</option>

<%
    while (rs.next()) {
%>

<option value="<% out.print(rs.getString(1));%>,<% out.print(rs.getString(4));%>"><% out.print(rs.getString(2));%></option>

<%}

        } catch (Exception e) {
            out.print("Error PSQL" + e);
        }
  } %>