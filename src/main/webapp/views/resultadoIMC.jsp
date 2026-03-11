<%-- 
    Document   : resultadoIMC
    Created on : Mar 10, 2026, 10:04:48 PM
    Author     : emebp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.imcwebapp.model.Usuario"%>
<%@page import="java.time.LocalDate"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultado IMC - IMC Tracker</title>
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

        .result-text {
            color: #17477f;
            font-size: 24px;
            margin-bottom: 14px;
        }

        .btn-main {
            display: inline-block;
            margin-top: 25px;
            margin-right: 10px;
            padding: 12px 30px;
            font-size: 20px;
            font-weight: bold;
            color: white;
            border: none;
            border-radius: 30px;
            background: linear-gradient(to right, #8de3ff, #c8b0ff);
        }

        .btn-main:hover {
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
    <div class="section-title">Resultado del IMC</div>

    <div class="result-text">
        <strong>Usuario:</strong> <%= usuario.getNombreCompleto() %>
    </div>

    <div class="result-text">
        <strong>Fecha:</strong> <%= LocalDate.now() %>
    </div>

    <div class="result-text">
        <strong>Peso actual:</strong> <%= request.getAttribute("pesoActual") %> kg
    </div>

    <div class="result-text">
        <strong>IMC calculado:</strong> <%= request.getAttribute("imcCalculado") %>
    </div>

    <div class="result-text">
        <strong>Clasificación:</strong> <%= request.getAttribute("clasificacionIMC") %>
    </div>
    
    <div class="result-text">
        <strong>Observaciones:</strong> <%= request.getAttribute("observacion") %>
    </div>

    <form action="<%= request.getContextPath() %>/GuardarIMCServlet" method="post" style="display:inline;">
        <input type="hidden" name="peso" value="<%= request.getAttribute("pesoActual") %>">
        <input type="hidden" name="imc" value="<%= request.getAttribute("imcCalculado") %>">
        <button type="submit" class="btn btn-main">Guardar medición</button>
    </form>

    <a href="<%= request.getContextPath() %>/CalculoIMCServlet" class="btn btn-main">Nuevo cálculo</a>
</div>

</body>
</html>