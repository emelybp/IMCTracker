<%-- 
    Document   : historialIMC
    Created on : Mar 10, 2026, 11:51:16 PM
    Author     : emebp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.imcwebapp.model.Usuario"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Historial IMC - IMC Tracker</title>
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
            max-width: 1000px;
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
            font-size: 22px;
            margin-bottom: 12px;
        }

        .btn-main {
            display: inline-block;
            margin-top: 20px;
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

        table {
            background-color: white;
        }
        
        #tablaHistorial {
            background-color: white;
            color: #17477f;
            font-size: 18px;
        }

        #tablaHistorial th {
            background-color: #d9efff;
            color: #163f73;
            text-align: center;
        }

        #tablaHistorial td {
            color: #17477f;
            text-align: center;
            vertical-align: middle;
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
    <div class="section-title">Historial de IMC</div>

    <div class="info-text">
        <strong>Usuario:</strong> <%= usuario.getNombreCompleto() %>
    </div>

    <div class="info-text">
        <strong>Estatura:</strong> <%= usuario.getEstatura() %> m
    </div>

    <table class="table table-bordered table-striped" id="tablaHistorial">
        <thead>
            <tr>
                <th>Fecha</th>
                <th>Peso (kg)</th>
                <th>IMC</th>
                <th>Rango</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td colspan="4">Cargando historial...</td>
            </tr>
        </tbody>
    </table>

    <a href="<%= request.getContextPath() %>/CalculoIMCServlet" class="btn btn-main">Nueva medición</a>
</div>

<script>
    const apiUrl = '<%= request.getContextPath() %>/api/historial/<%= usuario.getIdUsuario() %>';

    function clasificarIMC(imc) {
        if (imc < 18.5) return "Bajo peso";
        if (imc < 25) return "Normal";
        if (imc < 30) return "Sobrepeso";
        return "Obesidad";
    }
    
    fetch(apiUrl)
        .then(response => response.json())
        .then(data => {
            const tbody = document.querySelector('#tablaHistorial tbody');
            tbody.innerHTML = '';

            if (!data || data.length === 0) {
                const row = document.createElement('tr');
                row.innerHTML = '<td colspan="3">No hay mediciones registradas aun.</td>';
                tbody.appendChild(row);
                return;
            }

            data.forEach(item => {
                const row = document.createElement('tr');

                const tdFecha = document.createElement('td');
                tdFecha.textContent = item.fechaMedicion;

                const tdPeso = document.createElement('td');
                tdPeso.textContent = item.peso;

                const tdImc = document.createElement('td');
                tdImc.textContent = item.imc;
                
                const tdRango = document.createElement('td');
                tdRango.textContent = clasificarIMC(item.imc);

                row.appendChild(tdFecha);
                row.appendChild(tdPeso);
                row.appendChild(tdImc);
                row.appendChild(tdRango);

                tbody.appendChild(row);
            });
        })
        .catch(error => {
            console.error("Error al cargar historial:", error);
            const tbody = document.querySelector('#tablaHistorial tbody');
            tbody.innerHTML = '<tr><td colspan="3">Error al cargar el historial.</td></tr>';
        });
</script>

</body>
</html>
