<%-- 
    Document   : registro
    Created on : Mar 10, 2026, 10:04:31 PM
    Author     : emebp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro de Usuario - IMC Tracker</title>
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

    <style>
        body {
            background-color: #004b93;
            font-family: "Trebuchet MS", Arial, sans-serif;
        }

        .top-banner {
            background: #f2f2f2;
            border-radius: 30px;
            margin: 20px auto;
            padding: 12px;
            text-align: center;
            max-width: 900px;
        }

        .top-banner h1 {
            margin: 0;
            color: #0b3d75;
            font-weight: bold;
        }

        .main-card {
            background: #f2f2f2;
            border-radius: 30px;
            max-width: 900px;
            margin: 20px auto;
            padding: 30px 50px;
        }

        .section-title {
            display: inline-block;
            background: #9fd8ff;
            border: 2px solid #5e7ea5;
            padding: 12px 25px;
            font-size: 26px;
            font-weight: bold;
            color: #163f73;
            margin-bottom: 30px;
        }

        .form-label {
            color: #17477f;
            font-size: 28px;
            font-weight: normal;
            margin-top: 10px;
        }

        .form-control-custom {
            border: none;
            border-bottom: 2px solid #333;
            border-radius: 0;
            background: transparent;
            box-shadow: none;
            font-size: 22px;
            color: #17477f;
        }

        .form-control-custom:focus {
            box-shadow: none;
            border-color: #17477f;
        }

        .btn-create {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 35px;
            font-size: 22px;
            font-weight: bold;
            color: white;
            border: none;
            border-radius: 30px;
            background: linear-gradient(to right, #8de3ff, #c8b0ff);
        }

        .btn-create:hover {
            color: white;
            opacity: 0.95;
        }

        .login-link {
            margin-left: 15px;
            font-size: 16px;
        }

        .alert ul {
            margin-bottom: 0;
        }
    </style>
</head>
<body>

<div class="top-banner">
    <h1>IMC TRACKER</h1>
</div>

<div class="main-card">
    <div class="section-title">REGISTRO DE USUARIO</div>

    <% if (request.getAttribute("errores") != null) { %>
        <div class="alert alert-danger">
            <ul>
                <% for (String error : (java.util.List<String>) request.getAttribute("errores")) { %>
                    <li><%= error %></li>
                <% } %>
            </ul>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/RegistroServlet" method="post">
        <div class="row">
            <div class="col-md-5">
                <label class="form-label" for="nombre">Nombre:</label>
            </div>
            <div class="col-md-7">
                <input type="text" class="form-control form-control-custom" id="nombre" name="nombre"
                       value="<%= request.getAttribute("nombre") != null ? request.getAttribute("nombre") : "" %>" required>
            </div>
        </div>

        <div class="row" style="margin-top: 10px;">
            <div class="col-md-5">
                <label class="form-label" for="apellido">Apellido:</label>
            </div>
            <div class="col-md-7">
                <input type="text" class="form-control form-control-custom" id="apellido" name="apellido"
                       value="<%= request.getAttribute("apellido") != null ? request.getAttribute("apellido") : "" %>" required>
            </div>
        </div>

        <div class="row" style="margin-top: 10px;">
            <div class="col-md-5">
                <label class="form-label" for="username">Usuario:</label>
            </div>
            <div class="col-md-7">
                <input type="text" class="form-control form-control-custom" id="username" name="username"
                       value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>" required>
            </div>
        </div>

        <div class="row" style="margin-top: 10px;">
            <div class="col-md-5">
                <label class="form-label" for="password">Contraseña:</label>
            </div>
            <div class="col-md-7">
                <input type="password" class="form-control form-control-custom" id="password" name="password" required>
            </div>
        </div>

        <div class="row" style="margin-top: 10px;">
            <div class="col-md-5">
                <label class="form-label" for="edad">Edad:</label>
            </div>
            <div class="col-md-7">
                <input type="number" class="form-control form-control-custom" id="edad" name="edad"
                       value="<%= request.getAttribute("edad") != null ? request.getAttribute("edad") : "" %>" required>
            </div>
        </div>

        <div class="row" style="margin-top: 10px;">
            <div class="col-md-5">
                <label class="form-label" for="sexo">Género:</label>
            </div>
            <div class="col-md-7">
                <select class="form-control form-control-custom" id="genero" name="genero" required>
                    <option value="">Selecciona una opción</option>
                    <option value="Femenino" <%= "Femenino".equals(request.getAttribute("genero")) ? "selected" : "" %>>Femenino</option>
                    <option value="Masculino" <%= "Masculino".equals(request.getAttribute("genero")) ? "selected" : "" %>>Masculino</option>
                    <option value="Otro" <%= "Otro".equals(request.getAttribute("genero")) ? "selected" : "" %>>Otro</option>
                </select>
            </div>
        </div>

        <div class="row" style="margin-top: 10px;">
            <div class="col-md-5">
                <label class="form-label" for="estatura">Estatura:</label>
            </div>
            <div class="col-md-7">
                <input type="number" step="0.01" class="form-control form-control-custom" id="estatura" name="estatura"
                       value="<%= request.getAttribute("estatura") != null ? request.getAttribute("estatura") : "" %>" required>
            </div>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-create">+ Crear</button>
            <a class="login-link" href="<%= request.getContextPath() %>/views/login.jsp">Ir a iniciar sesión</a>
        </div>
    </form>
</div>

</body>
</html>
