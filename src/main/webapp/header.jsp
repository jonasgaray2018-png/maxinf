<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // ========= VALIDA SESIÓN UNA SOLA VEZ (para todo el sistema) =========
    HttpSession sesionOk = request.getSession(false);
    String idrol = "0";
    String usuario = "USUARIO";

    // Si no hay sesión y NO estamos en login/index → redirigir
    if (sesionOk == null || sesionOk.getAttribute("usuario") == null || sesionOk.getAttribute("idrol") == null) {
        String pagina = request.getRequestURI();
        if (!pagina.endsWith("login.jsp") && !pagina.endsWith("index.jsp") && !pagina.contains("LoginServlet")) {
            response.sendRedirect("index.jsp");
            return;  // ← Esto detiene todo el procesamiento
        }
    } else {
        idrol = sesionOk.getAttribute("idrol").toString();
        if (sesionOk.getAttribute("usuario") != null) {
            usuario = sesionOk.getAttribute("usuario").toString().toUpperCase();
        }
    }
%>
<!DOCTYPE html>
<html lang="es-ES">

    <head>

        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
        <meta name="description" content="">
        <meta name="author" content="">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="css/sb-admin-2.min.css" rel="stylesheet">
        <link href="css/all.min.css" rel="stylesheet" type="text/css">
        <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

        <script src="js/jquery-3.7.1.min.js"></script>
        <title>MAXINF</title>
        <!--ESTE ES EL COLOR DEL DE LOS HEADER-->
        <style>
            body {
                background-color: #0cb7f2; /* Cambia este valor al color que prefieras */
            }
            .card-body {
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 20px; /* Ajusta el padding según sea necesario */
            }
            .card-body img {
                width: 30%;
                height: auto;
            }
            .modal-content {
                background-color: #7ce8f2; /* color del modal para cerrar sesión */
            }
            .bg-celeste {
                background-color: #076e91; /* header */
            }
            .text-dark-celeste {
                color: #046da3; /* header */
            }
            .bg-azul {
                background-color: #046da3; /* Color de fondo de síntoma */
                color: blue; /* color de letras */
            }
        </style>
    </head>

    <body id="page-top">

        <!-- Page Wrapper -->
        <div id="wrapper">

            <!-- Sidebar -->
            <ul class="navbar-nav bg-gradient-primary sidebar sidebar-dark accordion" id="accordionSidebar">

                <!-- Sidebar - Brand -->
                <a class="sidebar-brand d-flex align-items-center justify-content-center" href="dashboard.jsp">
                    <div class="sidebar-brand-icon rotate-n-15">
                        <i class="fas fa-fw fa-chart-line"></i>
                    </div>
                    <div class="sidebar-brand-text mx-3">MAXINF </div>
                </a>

                <!-- Divider -->
                <hr class="sidebar-divider my-0">

                <!-- Nav Item - Dashboard -->
                <li class="nav-item active">
                    <a class="nav-link" href="dashboard.jsp">
                        <i class="fas fa-solid fa-bars"></i>
                        <span>Menú</span></a>
                </li>

                <!-- Divider -->
                <hr class="sidebar-divider">

                <!-- Heading -->
                <div class="sidebar-heading">
                    Gestión
                </div>

                <!-- Nav Item - Pages Collapse Menu -->
                <li class="nav-item">
                    <a class="nav-link collapsed" href="#" data-toggle="collapse" data-target="#collapseTwo"
                       aria-expanded="true" aria-controls="collapseTwo">
                        <i class="fas fa-fw fa-cog"></i>
                        <span>REFERENCIALES</span>
                    </a>
                    <%HttpSession sesion = request.getSession(false);%>
                    <div id="collapseTwo" class="collapse" aria-labelledby="headingTwo" data-parent="#accordionSidebar">
                        <div class="bg-white py-2 collapse-inner rounded">
                            <h6 class="collapse-header">Referenciales:</h6>
                            <% if (sesion.getAttribute("idrol").equals("1")) { %>
                            <a class="collapse-item" href="Roles.jsp">Roles</a>
                            <a class="collapse-item" href="USUARIOS.jsp">Usuarios</a>
                            <% } %>
                            <% if (sesion.getAttribute("idrol").equals("2") || sesion.getAttribute("idrol").equals("1")) { %>
                            <a class="collapse-item" href="CLIENTES.jsp">Clientes</a>
                            <% } %>
                            <% if (sesion.getAttribute("idrol").equals("4") || sesion.getAttribute("idrol").equals("1")) { %>
                            <a class="collapse-item" href="PRODUCTOS.jsp">Productos</a>
                            <% } %>
                            <% if (sesion.getAttribute("idrol").equals("4") || sesion.getAttribute("idrol").equals("1")) { %>
                            <a class="collapse-item" href="Paises.jsp">Paises</a>
                            <% } %>
                            <% if (sesion.getAttribute("idrol").equals("4") || sesion.getAttribute("idrol").equals("1")) { %>
                            <a class="collapse-item" href="Proveedores.jsp">Proveedores</a>
                            <% } %>
                            
                        </div>
                    </div>
                </li>

                <!-- Nav Item - Utilities Collapse Menu -->
                <li class="nav-item">
                    <a class="nav-link collapsed" href="#" data-toggle="collapse" data-target="#collapseUtilities"
                       aria-expanded="true" aria-controls="collapseUtilities">
                        <i class="fas fa-fw fa-wrench"></i>
                        <span>PROCESOS</span>
                    </a>
                    <div id="collapseUtilities" class="collapse" aria-labelledby="headingUtilities"
                         data-parent="#accordionSidebar">
                        <div class="bg-white py-2 collapse-inner rounded">
                            <h6 class="collapse-header">Procesos:</h6>
                            <% if (sesion.getAttribute("idrol").equals("4") || sesion.getAttribute("idrol").equals("1")) { %>
                           <a class="collapse-item" href="listacompras.jsp">COMPRAS</a>
                            <% } %>
                            <% if (sesion.getAttribute("idrol").equals("1") || sesion.getAttribute("idrol").equals("2")) { %>
                            <a class="collapse-item" href="listaventas.jsp">VENTAS</a>
                            <% } %>
                            <% if (sesion.getAttribute("idrol").equals("1") || sesion.getAttribute("idrol").equals("2")) { %>
                            <a class="collapse-item" href="listaInventario.jsp">INVENTARIO</a>
                            <% } %>
                            <!--a class="collapse-item" href="listaventas.jsp">listaventas</a>
                            <!-- <a class="collapse-item" href="utilities-border.html">Borders</a>
                             <a class="collapse-item" href="utilities-animation.html">Animations</a>
                             <a class="collapse-item" href="utilities-other.html">Other</a>-->

                        </div>
                    </div>
                </li>
                <li class="nav-item">
                    <a class="nav-link collapsed" href="#" data-toggle="collapse" data-target="#collapseUtilities2"
                       aria-expanded="true" aria-controls="collapseUtilities2">
                        <i class="fas fa-fw fa-print"></i>
                        <span>INFORMES</span>
                    </a>
                    <div id="collapseUtilities2" class="collapse" aria-labelledby="headingUtilities"
                         data-parent="#accordionSidebar">
                        <div class="bg-white py-2 collapse-inner rounded">
                            <h6 class="collapse-header">Informes:</h6>
                            
                            <% if (sesion.getAttribute("idrol").equals("4") || sesion.getAttribute("idrol").equals("1")) { %>
                           
                            <a class="collapse-item" data-bs-target="#modalcompra" data-bs-toggle="modal">Informe de Compras</a>
                            <% } %>
                            <% if (sesion.getAttribute("idrol").equals("2") || sesion.getAttribute("idrol").equals("1")) { %>
                           <a class="collapse-item" data-bs-target="#modalservicio" data-bs-toggle="modal">Informe de Ventas</a>
                            <% } %>
                            <% if (sesion.getAttribute("idrol").equals("2") || sesion.getAttribute("idrol").equals("1")) { %>
                           <a class="collapse-item" data-bs-target="#modalUsuario" data-bs-toggle="modal">Informe de Aj. Inventario</a>
                            <% } %>
                            <!--a class="collapse-item" href="listaventas.jsp">listaventas</a>
                            <!-- <a class="collapse-item" href="utilities-border.html">Borders</a>
                             <a class="collapse-item" href="utilities-animation.html">Animations</a>
                             <a class="collapse-item" href="utilities-other.html">Other</a>-->

                        </div>
                    </div>
                </li>


                <!-- Divider -->
                <hr class="sidebar-divider">

                <!-- Heading -->

                <!-- Divider -->
                <hr class="sidebar-divider d-none d-md-block">

                <!-- Sidebar Toggler (Sidebar) -->
                <div class="text-center d-none d-md-inline">
                    <button class="rounded-circle border-0" id="sidebarToggle"></button>
                </div>

                <!-- Sidebar Message -->


            </ul>
            <!-- End of Sidebar -->

            <!-- Content Wrapper -->
            <div id="content-wrapper" class="d-flex flex-column">

                <!-- Main Content -->
                <div id="content">

                    <!-- Topbar -->
                    <nav class="navbar navbar-expand navbar-light bg-white topbar mb-4 static-top shadow">

                        <!-- Sidebar Toggle (Topbar) -->
                        <button id="sidebarToggleTop" class="btn btn-link d-md-none rounded-circle mr-3">
                            <i class="fa fa-bars"></i>
                        </button>

                        <!-- Topbar Search -->
                        <form
                            class="d-none d-sm-inline-block form-inline mr-auto ml-md-3 my-2 my-md-0 mw-100 navbar-search">
                            <div class="input-group">
                                <!--<input type="text" class="form-control bg-light border-0 small" placeholder="Search for..."
                                       aria-label="Search" aria-describedby="basic-addon2">
                                <div class="input-group-append">
                                    <button class="btn btn-primary" type="button">
                                        <i class="fas fa-search fa-sm"></i>
                                    </button>
                                </div>-->
                            </div>
                        </form>

                        <!-- Topbar Navbar -->
                        <ul class="navbar-nav ml-auto">

                            <!-- Nav Item - Search Dropdown (Visible Only XS) -->
                            <li class="nav-item dropdown no-arrow d-sm-none">
                                <a class="nav-link dropdown-toggle" href="#" id="searchDropdown" role="button"
                                   data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                    <i class="fas fa-search fa-fw"></i>
                                </a>
                                <!-- Dropdown - Messages -->
                                <div class="dropdown-menu dropdown-menu-right p-3 shadow animated--grow-in"
                                     aria-labelledby="searchDropdown">
                                    <form class="form-inline mr-auto w-100 navbar-search">
                                        <div class="input-group">
                                            <input type="text" class="form-control bg-light border-0 small"
                                                   placeholder="Search for..." aria-label="Search"
                                                   aria-describedby="basic-addon2">
                                            <div class="input-group-append">
                                                <button class="btn btn-primary" type="button">
                                                    <i class="fas fa-search fa-sm"></i>
                                                </button>
                                            </div>
                                        </div>
                                    </form>
                                </div>
                            </li>
                            <li>
                                <div class="modal fade" id="modalinventario" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                    <div class="modal-dialog">
                                        <div class="modal-content">
                                            <div class="modal-header">
                                                <h5 class="modal-title" id="exampleModalLabel" style="color: black">INFORME DE AJUSTE DE INVENTARIO</h5>
                                            </div>
                                            <div class="mb-3">
                                                <label for="iiniciol" class="form-label" style="color: black">INGRESE RANGO DE FECHA</label>
                                            </div>
                                            <div class="mb-3">
                                                <label for="iinicio" class="form-label">Fecha Inicio</label>
                                                <input type="date" id="iinicio" name="iinicio" class="form-control">
                                            </div>
                                            <div class="mb-3">
                                                <label for="ifin" class="form-label">Fecha Final</label>
                                                <input type="date" id="ifin" name="ifin" class="form-control">
                                            </div>
                                            <div id="mensaje2"></div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">CANCELAR</button>
                                                <button class="btn btn-success btn-add" 
                                                        onclick="window.open('reportesVista/Informe_VentasF.jsp?fechaini=' + document.getElementById('iinicio').value + '&fechafi=' + document.getElementById('ifin').value, '_blank')">
                                                    <i class="fas fa-print">IMPRIMIR</i>
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </li>



                            <div class="topbar-divider d-none d-sm-block"></div>

                            <!-- Nav Item - User Information -->
                            <li class="nav-item dropdown no-arrow">
                                <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button"
                                   data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                    <span class="mr-2 d-none d-lg-inline text-gray-600 small">USUARIO</span>
                                    <img class="img-profile rounded-circle"
                                         src="img/perfil.png">
                                </a>
                                <!-- Dropdown - User Information -->
                                <div class="dropdown-menu dropdown-menu-right shadow animated--grow-in"
                                     aria-labelledby="userDropdown">
                                    
                                    <% if (sesion.getAttribute("idrol").equals("1")) { %>
                            
                                    <a class="dropdown-item" href="Roles.jsp">
                                        <i class="fas fa-user fa-sm fa-fw mr-2 text-gray-400"></i>
                                        Roles
                                    </a>
                                    <% } %>
                                    <div class="dropdown-divider"></div>
                                    <a class="dropdown-item" data-toggle="modal" data-target="#logoutModal">
                                        <i class="fas fa-sign-out-alt fa-sm fa-fw mr-2 text-gray-400"></i>
                                        SALIR
                                    </a>
                                </div>
                            </li>

                        </ul>
                        <ul>
                            <li>
                                <div class="modal fade" id="modalservicio" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                    <div class="modal-dialog modal-dialog-scrollable" style="max-width: 500px;">
                                        <div class="modal-content">
                                            <div class="modal-header">
                                                <h5 class="modal-title" id="exampleModalLabel">INFORME DE VENTAS</h5>
                                            </div>
                                            <div class="modal-body">

                                                <!-- Rango de Fechas -->
                                                <div class="mb-3">
                                                    <label for="sinicio" class="form-label">Fecha Desde</label>
                                                    <input type="date" id="sinicio" name="sinicio" class="form-control">
                                                </div>
                                                <div class="mb-3">
                                                    <label for="sfin" class="form-label">Fecha Hasta</label>
                                                    <input type="date" id="sfin" name="sfin" class="form-control">
                                                </div>

                                                <!-- Filtrar por Persona -->
                                                <div class="mb-3">
                                                    <input type="checkbox" id="filtroPersonaCheckbox" name="filtroPersonaCheckbox" onclick="toggleFiltroPersona(this.checked)">
                                                    <label for="filtroPersonaCheckbox">Filtrar por Clientes</label>
                                                </div>
                                                <div class="mb-3" id="personaFiltroDiv" style="display: none;">
                                                    <label for="persona" class="form-label">Seleccionar Cliente</label>
                                                    <div class="input-group">
                                                        <input type="hidden" class="form-control" name="per" id="per">
                                                        <input data-bs-target="#exampleModal2" data-bs-toggle="modal" type="text" class="form-control mt-2" name="nper" id="nper" placeholder="click para asignar" readonly>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="mensaje2"></div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" onclick="resetFormulario()">
                                                    <i class="fas fa-arrow-left"></i> CANCELAR
                                                </button>
                                                <button class="btn btn-success btn-add" onclick="enviarDatosReporte()">
                                                    <i class="fas fa-print"></i> IMPRIMIR
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            
                            <li>
                                <div class="modal fade" id="modalUsuario" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                    <div class="modal-dialog modal-dialog-scrollable" style="max-width: 500px;">
                                        <div class="modal-content">
                                            <div class="modal-header">
                                                <h5 class="modal-title" id="exampleModalLabel">INFORME DE AJUSTES DE INVENTARIO</h5>
                                            </div>
                                            <div class="modal-body">

                                                <!-- Rango de Fechas -->
                                                <div class="mb-3">
                                                    <label for="ajuInicio" class="form-label">Fecha Desde</label>
                                                    <input type="date" id="ajuInicio" name="ajuInicio" class="form-control">
                                                </div>
                                                <div class="mb-3">
                                                    <label for="ajuFin" class="form-label">Fecha Hasta</label>
                                                    <input type="date" id="ajuFin" name="ajuFin" class="form-control">
                                                </div>

                                                <!-- Filtrar por Persona -->
                                                <div class="mb-3">
                                                    <input type="checkbox" id="filtroUsuarioCheckbox" name="filtroUsuarioCheckbox" onclick="toggleFiltroUsuario(this.checked)">
                                                    <label for="filtroUsuarioCheckbox">Filtrar por Usuarios</label>
                                                </div>
                                                <div class="mb-3" id="UsuarioFiltroDiv" style="display: none;">
                                                    <label for="persona" class="form-label">Seleccionar Cliente</label>
                                                    <div class="input-group">
                                                        <input type="hidden" class="form-control" name="usu" id="usu">
                                                        <input data-bs-target="#exampleModal2" data-bs-toggle="modal" type="text" class="form-control mt-2" name="nper" id="nper" placeholder="click para asignar" readonly>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="mensaje2"></div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" onclick="resetFormulario()">
                                                    <i class="fas fa-arrow-left"></i> CANCELAR
                                                </button>
                                                <button class="btn btn-success btn-add" onclick="enviarDatosUsuario()">
                                                    <i class="fas fa-print"></i> IMPRIMIR
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            
                            <li>
                                <div class="modal fade" id="modalcompra" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                    <div class="modal-dialog modal-dialog-scrollable" style="max-width: 500px;">
                                        <div class="modal-content">
                                            <div class="modal-header">
                                                <h5 class="modal-title" id="exampleModalLabel">INFORME DE COMPRAS</h5>
                                            </div>
                                            <div class="modal-body">

                                                <!-- Rango de Fechas -->
                                                <div class="mb-3">
                                                    <label for="finicio" class="form-label">Fecha Desde</label>
                                                    <input type="date" id="finicio" name="finicio" class="form-control">
                                                </div>
                                                <div class="mb-3">
                                                    <label for="ffin" class="form-label">Fecha Hasta</label>
                                                    <input type="date" id="ffin" name="ffin" class="form-control">
                                                </div>
                                                 <!-- Filtrar por Proveedor -->
                                                <div class="mb-3">
                                                    <input type="checkbox" id="filtroProveedorCheckbox" name="filtroProveedorCheckbox" onclick="toggleFiltroProveedor(this.checked)">
                                                    <label for="filtroProveedorCheckbox">Filtrar por Proveedor</label>
                                                </div>
                                                <div class="mb-3" id="proveedorFiltroDiv" style="display: none;">
                                                    <label for="proveedor" class="form-label">Seleccionar Proveedor:</label>
                                                    <div class="input-group">
                                                        <input type="hidden" class="form-control" name="pro" id="pro">
                                                        <input data-bs-target="#exampleModal3" data-bs-toggle="modal" type="text" class="form-control mt-2" name="pron" id="pron" placeholder="click para asignar" readonly>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="mensaje2"></div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" onclick="resetFormulario()">
                                                    <i class="fas fa-arrow-left"></i> CANCELAR
                                                </button>
                                                <button class="btn btn-success btn-add" onclick="enviarDatosReporteCompra()">
                                                    <i class="fas fa-print"></i> IMPRIMIR
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            
                            <li>
                                <!-- lista proveedores-->
                                <div class="modal fade" id="exampleModal3" aria-hidden="true" aria-labelledby="exampleModal3" tabindex="-1">
                                    <div class="modal-dialog" style="max-width: 800px;"> 
                                        <div class="row">
                                            <div class="modal-content">
                                                <div class="d-flex justify-content-between align-items-center mb-4">
                                                    <h1 class="col-form-label">LISTADO DE PROVEEDORES</h1>
                                                    <div>
                                                        <div class="search-bar">
                                                            <input type="text" class="form-control" id="proveedorbuscador" placeholder="Buscar...">
                                                            <button class="btn btn-success btn-add" data-bs-toggle="modal" id="salirpais"  data-bs-target="#modalcompra" title="volver al formulario">
                                                                <i class="fas fa-times"></i> Cancelar
                                                            </button>
                                                        </div>
                                                    </div>
                                                </div>
                                                <table class="table table-striped" id="proveedores">
                                                    <thead>
                                                        <tr>
                                                            <th>CODIGO</th>
                                                            <th>NOMBRE</th>
                                                            <th>CI</th>
                                                            <th>SELECCIONAR</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>

                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </li>
                            
                            <li>
                                <!-- lista CLIENTES-->
                                <div class="modal fade" id="exampleModal2" aria-hidden="true" aria-labelledby="exampleModal2" tabindex="-1">
                                    <div class="modal-dialog" style="max-width: 800px;"> 
                                        <div class="row">
                                            <div class="modal-content">
                                                <div class="d-flex justify-content-between align-items-center mb-4">
                                                    <h1 class="col-form-label">LISTADO DE CLIENTES</h1>
                                                    <div>
                                                        <div class="search-bar">
                                                            <input type="text" class="form-control" id="buscadorpersonas" placeholder="Buscar...">
                                                            <button class="btn btn-success btn-add" data-bs-toggle="modal" id="salirpais"  data-bs-target="#modalservicio" title="volver al formulario">
                                                                <i class="fas fa-times"></i> Cancelar
                                                            </button>
                                                        </div>
                                                    </div>
                                                </div>
                                                <table class="table table-striped" id="resultadop">
                                                    <thead>
                                                        <tr>
                                                            <th>CODIGO</th>
                                                            <th>NOMBRE</th>
                                                            <th>CI</th>
                                                            <th>SELECCIONAR</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>

                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </li>
                        </ul>

                    </nav>
