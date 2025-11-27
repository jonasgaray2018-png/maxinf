<%-- 
    Document   : conexion
    Created on : 16 abr. 2024, 08:34:26
    Author     :user
--%>

<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%
    Connection conn = null;
    Class.forName("org.postgresql.Driver");
    conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/maxinfbd", "postgres", "Arnaldo7g");

    if (conn != null) {
       // out.print("conectado<br>");
    } else {
        out.print("No conectado<br>");
    }

%>
