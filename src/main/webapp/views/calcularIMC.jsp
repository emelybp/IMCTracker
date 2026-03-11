<%-- 
    Document   : calcularIMC
    Created on : Mar 10, 2026, 10:04:39 PM
    Author     : emebp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.imcwebapp.model.Usuario"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cálculo de IMC - IMC Tracker</title>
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

        .info-text {
            color: #17477f;
            font-size: 24px;
            margin-bottom: 12px;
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

        .btn-calculate {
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

        .btn-calculate:hover {
            color: white;
            opacity: 0.95;
        }
        
        .btn-logout {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 25px;
            font-size: 18px;
            font-weight: bold;
            color: white;
            border: none;
            border-radius: 30px;
            background: #d9534f;
            text-decoration: none;
        }

        .btn-logout:hover {
            color: white;
            opacity: 0.95;
            text-decoration: none;
        }
    </style>
</head>
<body>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");
    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/LoginServlet");
        return;
    }
%>

<div class="top-banner">
    <h1>IMC TRACKER</h1>
</div>

<div style="text-align:right; max-width:900px; margin:10px auto; color:white;">
    Usuario: <%= usuario.getNombre() %> 
    | 
    <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn-logout">
        Cerrar sesión
    </a>
</div>
<div class="main-card">
    <div class="section-title">Calculo de IMC</div>

    <% if (request.getAttribute("errores") != null) { %>
        <div class="alert alert-danger">
            <ul>
                <% for (String error : (java.util.List<String>) request.getAttribute("errores")) { %>
                    <li><%= error %></li>
                <% } %>
            </ul>
        </div>
    <% } %>

    <div class="info-text">
        <strong>Usuario:</strong> <%= usuario.getNombreCompleto() %>
    </div>

    <div class="info-text">
        <strong>Estatura registrada:</strong> <%= usuario.getEstatura() %> m
    </div>

    <form action="<%= request.getContextPath() %>/CalculoIMCServlet" method="post">
        <div class="row" style="margin-top: 20px;">
            <div class="col-md-5">
                <label class="form-label" for="peso">Peso actual (kg):</label>
            </div>
            <div class="col-md-7">
                <input type="number" step="0.01" class="form-control form-control-custom" id="peso" name="peso"
                       value="<%= request.getAttribute("peso") != null ? request.getAttribute("peso") : "" %>" required>
            </div>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-calculate">Calcular IMC</button>
        </div>
    </form>
</div>

</body>
</html>
