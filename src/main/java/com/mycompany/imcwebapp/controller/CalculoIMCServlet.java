/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.imcwebapp.controller;

import com.mycompany.imcwebapp.model.Usuario;
import com.mycompany.imcwebapp.service.IMCService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author emebp
 */
@WebServlet("/CalculoIMCServlet")
public class CalculoIMCServlet extends HttpServlet {

    private final IMCService imcService = new IMCService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("usuarioLogueado") == null) {
            response.sendRedirect(request.getContextPath() + "/LoginServlet");
            return;
        }

        request.getRequestDispatcher("/views/calcularIMC.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("usuarioLogueado") == null) {
            response.sendRedirect(request.getContextPath() + "/LoginServlet");
            return;
        }

        Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");
        String pesoStr = request.getParameter("peso");

        List<String> errores = new ArrayList<>();
        double peso = 0;

        if (pesoStr == null || pesoStr.trim().isEmpty()) {
            errores.add("El peso es obligatorio.");
        } else {
            try {
                peso = Double.parseDouble(pesoStr);
                if (!imcService.pesoValido(peso)) {
                    errores.add("El peso debe ser mayor que 0.");
                }
            } catch (NumberFormatException e) {
                errores.add("El peso debe ser un número válido.");
            }
        }

        if (!errores.isEmpty()) {
            request.setAttribute("errores", errores);
            request.setAttribute("peso", pesoStr);
            request.getRequestDispatcher("/views/calcularIMC.jsp").forward(request, response);
            return;
        }

        double imc = imcService.calcularIMC(peso, usuario.getEstatura());
        String clasificacion = imcService.clasificarIMC(imc);
        
        String observacion;

        switch (clasificacion) {
            case "Bajo peso":
                observacion = "Tu índice indica bajo peso. Se recomienda revisar tus hábitos alimenticios.";
                break;
            case "Peso normal":
                observacion = "Tu índice se encuentra dentro del rango saludable.";
                break;
            case "Sobrepeso":
                observacion = "Tu índice indica sobrepeso. Se recomienda cuidar alimentación y actividad física.";
                break;
            default:
                observacion = "Tu índice indica obesidad. Es recomendable buscar orientación médica inmediata.";
                break;
        }

        DecimalFormat df = new DecimalFormat("#.00");
        double imcRedondeado = Double.parseDouble(df.format(imc).replace(",", "."));

        request.setAttribute("pesoActual", peso);
        request.setAttribute("imcCalculado", imcRedondeado);
        request.setAttribute("clasificacionIMC", clasificacion);
        request.setAttribute("observacion", observacion);

        request.getRequestDispatcher("/views/resultadoIMC.jsp").forward(request, response);
    }
}
