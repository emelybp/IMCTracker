/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.imcwebapp.rest;

import com.mycompany.imcwebapp.dao.MedicionIMCDAO;
import com.mycompany.imcwebapp.model.MedicionIMC;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

/**
 *
 * @author emebp
 */
@WebServlet("/api/historial/*")
public class HistorialRestServlet extends HttpServlet {

    private final MedicionIMCDAO medicionDAO = new MedicionIMCDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        String pathInfo = request.getPathInfo(); // por ejemplo: /2

        if (pathInfo == null || pathInfo.equals("/")) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\":\"Debe proporcionar el id del usuario.\"}");
            return;
        }

        int idUsuario;
        try {
            idUsuario = Integer.parseInt(pathInfo.substring(1));
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\":\"El id del usuario no es válido.\"}");
            return;
        }

        List<MedicionIMC> historial = medicionDAO.listarPorUsuario(idUsuario);

        PrintWriter out = response.getWriter();
        out.print("[");

        for (int i = 0; i < historial.size(); i++) {
            MedicionIMC m = historial.get(i);

            out.print("{");
            out.print("\"idMedicion\":" + m.getIdMedicion() + ",");
            out.print("\"idUsuario\":" + m.getIdUsuario() + ",");
            out.print("\"peso\":" + m.getPeso() + ",");
            out.print("\"imc\":" + m.getImc() + ",");
            out.print("\"fechaMedicion\":\"" + m.getFechaMedicion() + "\"");
            out.print("}");

            if (i < historial.size() - 1) {
                out.print(",");
            }
        }

        out.print("]");
        out.flush();
    }
}