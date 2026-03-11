/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.imcwebapp.controller;

import com.mycompany.imcwebapp.dao.UsuarioDAO;
import com.mycompany.imcwebapp.model.Usuario;
import com.mycompany.imcwebapp.service.IMCService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author emebp
 */
@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final IMCService imcService = new IMCService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/registro.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String edadStr = request.getParameter("edad");
        String genero = request.getParameter("genero");
        String estaturaStr = request.getParameter("estatura");

        List<String> errores = new ArrayList<>();

        int edad = 0;
        double estatura = 0;

        if (nombre == null || nombre.trim().isEmpty()) {
            errores.add("El nombre es obligatorio.");
        }

        if (apellido == null || apellido.trim().isEmpty()) {
            errores.add("El apellido es obligatorio.");
        }

        if (username == null || username.trim().isEmpty()) {
            errores.add("El nombre de usuario es obligatorio.");
        }

        if (password == null || password.trim().isEmpty()) {
            errores.add("La contraseña es obligatoria.");
        }

        try {
            edad = Integer.parseInt(edadStr);
            if (!imcService.edadValida(edad)) {
                errores.add("La edad mínima permitida es 15 años.");
            }
        } catch (NumberFormatException e) {
            errores.add("La edad debe ser un número válido.");
        }

        try {
            estatura = Double.parseDouble(estaturaStr);
            if (!imcService.estaturaValida(estatura)) {
                errores.add("La estatura debe estar entre 1.0 m y 2.5 m.");
            }
        } catch (NumberFormatException e) {
            errores.add("La estatura debe ser un número válido.");
        }

        if (genero == null || genero.trim().isEmpty()) {
            errores.add("El genero es obligatorio.");
        }

        if (username != null && !username.trim().isEmpty() && usuarioDAO.existeUsername(username)) {
            errores.add("El nombre de usuario ya existe. Elige otro.");
        }

        if (!errores.isEmpty()) {
            request.setAttribute("errores", errores);

            request.setAttribute("nombre", nombre);
            request.setAttribute("apellido", apellido);
            request.setAttribute("username", username);
            request.setAttribute("edad", edadStr);
            request.setAttribute("genero", genero);
            request.setAttribute("estatura", estaturaStr);

            request.getRequestDispatcher("/views/registro.jsp").forward(request, response);
            return;
        }

        Usuario usuario = new Usuario(nombre, apellido, username, password, edad, genero, estatura);

        boolean registrado = usuarioDAO.registrarUsuario(usuario);

        if (registrado) {
            request.setAttribute("mensajeExito", "Usuario registrado correctamente. Ahora puedes iniciar sesión. ");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
        } else {
            errores.add("Ocurrió un error al registrar el usuario.");
            request.setAttribute("errores", errores);
            request.getRequestDispatcher("/views/registro.jsp").forward(request, response);
        }
    }
}