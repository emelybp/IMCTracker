/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.imcwebapp.controller;

import com.mycompany.imcwebapp.dao.MedicionIMCDAO;
import com.mycompany.imcwebapp.model.MedicionIMC;
import com.mycompany.imcwebapp.model.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author emebp
 */
@WebServlet("/GuardarIMCServlet")
public class GuardarIMCServlet extends HttpServlet {

    private final MedicionIMCDAO medicionDAO = new MedicionIMCDAO();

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
        String imcStr = request.getParameter("imc");

        List<String> errores = new ArrayList<>();

        double peso = 0;
        double imc = 0;

        try {
            peso = Double.parseDouble(pesoStr);
        } catch (NumberFormatException e) {
            errores.add("El peso recibido no es válido.");
        }

        try {
            imc = Double.parseDouble(imcStr);
        } catch (NumberFormatException e) {
            errores.add("El IMC recibido no es válido.");
        }

        if (!errores.isEmpty()) {
            request.setAttribute("errores", errores);
            request.getRequestDispatcher("/views/resultadoIMC.jsp").forward(request, response);
            return;
        }

        MedicionIMC medicion = new MedicionIMC();
        medicion.setIdUsuario(usuario.getIdUsuario());
        medicion.setPeso(peso);
        medicion.setImc(imc);
        medicion.setFechaMedicion(Date.valueOf(LocalDate.now()));

        boolean guardado = medicionDAO.guardarMedicion(medicion);

        if (guardado) {
            response.sendRedirect(request.getContextPath() + "/HistorialServlet");
        } else {
            errores.add("No se pudo guardar la medición en la base de datos.");
            request.setAttribute("errores", errores);
            request.setAttribute("pesoActual", peso);
            request.setAttribute("imcCalculado", imc);
            request.getRequestDispatcher("/views/resultadoIMC.jsp").forward(request, response);
        }
    }
}
