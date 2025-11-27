<%@ page import="net.sf.jasperreports.engine.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.text.SimpleDateFormat" %> 
<%@ page import="java.sql.*" %> 
<%@ page import="java.util.Date" %>
<%@ page import="java.text.ParseException" %>
<%@ page import="net.sf.jasperreports.engine.util.*" %>
<%@ include file="../jsp/conexion.jsp" %>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%
   String filtrarPersona = request.getParameter("filtrarPersona");   
    if (filtrarPersona != null && filtrarPersona.equalsIgnoreCase("true")) {
        
        try {
        /* Indica el lugar donde se encuentra el archivo Jasper */
        File reportFile = new File(application.getRealPath("reportes/Informe_Ventas2.jasper"));
        /* Configura los parámetros */
            Map<String, Object> parametros = new HashMap<>();
            String persona = request.getParameter("persona");
            String iniciou = request.getParameter("fechaini");
            String finu = request.getParameter("fechafi");
            
            try {
                
                // Parsear la fecha con el formato en que la recibes (yyyy-MM-dd)
                SimpleDateFormat formatoEntrada = new SimpleDateFormat("yyyy-MM-dd");
                Date fechaini = formatoEntrada.parse(iniciou);
                Date fechafi = formatoEntrada.parse(finu);

                int idPersona = Integer.parseInt(persona);
                parametros.put("id", idPersona);
                parametros.put("fechaini", fechaini);
                parametros.put("fechafin", fechafi);

            } catch (ParseException e) {
                e.printStackTrace();
            }

            byte[] bytes = JasperRunManager.runReportToPdf(reportFile.getPath(), parametros, conn);
            response.setContentType("application/pdf");
            response.setContentLength(bytes.length);

            /* Envía el PDF al cliente */
            ServletOutputStream output = response.getOutputStream();
            output.write(bytes, 0, bytes.length);
            output.flush();
            output.close();
        } catch (java.io.FileNotFoundException ex) {
            ex.printStackTrace(); // Mostrar el error en la consola
        } catch (Exception e) {
            e.printStackTrace(); // Captura otras excepciones
        }
    
    } else {
            try {
                File reportFile = new File(application.getRealPath("reportes/Informe_Compras.jasper"));

                    Map<String, Object> parametros = new HashMap<>();
                    String proveedor = request.getParameter("proveedor");
                    String iniciou = request.getParameter("fechaini");
                    String finu = request.getParameter("fechafi");

                    try {

                        // Parsear la fecha con el formato en que la recibes (yyyy-MM-dd)
                        SimpleDateFormat formatoEntrada = new SimpleDateFormat("yyyy-MM-dd");
                        Date fechaini = formatoEntrada.parse(iniciou);
                        Date fechafi = formatoEntrada.parse(finu);

                        int idProveedor = Integer.parseInt(proveedor);
                        parametros.put("id", idProveedor);
                        parametros.put("fechaini", fechaini);
                        parametros.put("fechafin", fechafi);

                    } catch (ParseException e) {
                        e.printStackTrace();
                    }
                byte[] bytes = JasperRunManager.runReportToPdf(reportFile.getPath(), parametros, conn);
                response.setContentType("application/pdf");
                response.setContentLength(bytes.length);

                /* Envía el PDF al cliente */
                ServletOutputStream output = response.getOutputStream();
                output.write(bytes, 0, bytes.length);
                output.flush();
                output.close();
                } catch (java.io.FileNotFoundException ex) {
                    ex.printStackTrace(); // Mostrar el error en la consola
                } catch (Exception e) {
                    e.printStackTrace(); // Captura otras excepciones
                }
        }
%>
