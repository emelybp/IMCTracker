<%-- 
    Document   : login
    Created on : Mar 10, 2026, 10:04:25 PM
    Author     : emebp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Iniciar Sesión - IMC Tracker</title>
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

        .btn-login {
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

        .btn-login:hover {
            color: white;
            opacity: 0.95;
        }

        .register-link {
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
    <div class="section-title">Iniciar Sesion</div>

    <% if (request.getAttribute("mensajeExito") != null) { %>
        <div class="alert alert-success">
            <%= request.getAttribute("mensajeExito") %>
        </div>
    <% } %>

    <% if (request.getAttribute("errores") != null) { %>
        <div class="alert alert-danger">
            <ul>
                <% for (String error : (java.util.List<String>) request.getAttribute("errores")) { %>
                    <li><%= error %></li>
                <% } %>
            </ul>
        </div>
    <% } %>

    <form action="<%= request.getContextPath() %>/LoginServlet" method="post">
        <div class="row">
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

        <div class="text-center">
            <button type="submit" class="btn btn-login">Iniciar sesión</button>
            <a class="register-link" href="<%= request.getContextPath() %>/RegistroServlet">Ir a registro</a>
        </div>
    </form>
</div>

</body>
</html>