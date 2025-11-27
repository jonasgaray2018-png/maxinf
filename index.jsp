<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
        <meta name="description" content="" />
        <meta name="author" content="" />
        <title>Login</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" />
        <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
        <style>
            body {
                background-color: #87CEEB; /*BODY*/
            }
            #layoutAuthentication {
                background-image: url('img/productividad.png'); /* Cambia esto por la ruta de tu imagen */
                background-position: center;
                min-height: 75vh;
                align-items: center;
                justify-content: center;
            }
            .card {
                border: none;
                border-radius: 1rem;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }
            .card-header {
                background-color: #AFEEEE; /* color cabecera azul de INICIO */
                border-bottom: none;
                border-radius: 1rem 1rem 0 0;
            }
            .card-body {
                padding: 2rem;
            }
            .form-floating label {
                font-size: 0.9rem;
            }
            .btn-primary {
                background-color: #87CEEB; /*COLOR DE INICIAR SESION*/
                border: none;
            }
            .btn-primary:hover {
                background-color: #13653f;
            }
            .form-check-label {
                font-size: 0.85rem;
            }
            .small a {
                color: #4f1915;
                text-decoration: none;
            }
            .small a:hover {
                color: #244ec9;
                text-decoration: underline;
            }
            .container-fluid {
                padding: 1rem;
            }
            .footer-link {
                color: #6c757d;
                text-decoration: none;
            }
            .footer-link:hover {
                color: #c7dbd2;
                text-decoration: underline;
            }
        </style>
    </head>
    <body>

        <div id="layoutAuthentication">
            <div id="layoutAuthentication_content">
                <main>
                    <div class="container">
                        <div class="row justify-content-center">
                            <div class="col-lg-5">
                                <div class="card shadow-lg border-0 rounded-lg mt-5">
                                    <div class="card-header">
                                        <h3 class="text-center font-weight-light my-4">Inicia Sesión</h3>
                                    </div>
                                    <div class="card-body">
                                        <form  id="form">
                                            <input type="hidden" name="listar" value="cargar" />
                                            <div class="form-floating mb-3">
                                                <input class="form-control" type="text" name="nombre" id="nombre" required autocomplete="off"/>
                                                <label for="nombre">Nombre de Usuario</label>
                                            </div>
                                            <div class="form-floating mb-3">
                                                <input class="form-control" type="password" name="clave" id="clave" required />
                                                <label for="clave">Contraseña</label>
                                            </div>
                                            <!-- <div class="form-check mb-3">
                                                <input class="form-check-input" id="inputRememberPassword" type="checkbox" value="" />
                                                <label class="form-check-label" for="inputRememberPassword">Remember Password</label>
                                            </div>-->
                                            <div class="d-flex align-items-center justify-content-between mt-4 mb-0">
                                                <button type="button" id="acceder" class="btn btn-primary">Iniciar Sesión</button>
                                            </div>
                                            <div id="respuesta"></div>
                                        </form>
                                    </div>
                                    <div class="card-footer text-center py-3">
                                        <div class="small"><a href="register.html"></a></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </main>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
        <script src="https://code.jquery.com/jquery-3.6.0.min.js" crossorigin="anonymous"></script>

        <script>
            $(document).ready(function () {
                $("#acceder").on('click', function () {
                    solicitarlogin();
                });
            });

            function solicitarlogin() {
                var user = $("#nombre").val().trim();
                var psw = $("#clave").val().trim();
                $.ajax({
                    data: {action: 'login', user: user, psw: psw},
                    url: 'jsp/login.jsp',
                    type: 'POST',
                    success: function (response) {
                        response = response.trim();
                        if (response === "success") {
                            window.location.href = "dashboard.jsp";
                        } else if (response === "inactive") {
                            alert("El usuario está inactivo. Por favor, contacte al administrador.");
                        } else {
                            alert("Usuario o contraseña incorrectos");
                        }
                    },
                    error: function () {
                        alert("Error al procesar la solicitud");
                    }
                });
            }

        </script>
    </body>
</html>
