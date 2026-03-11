/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.imcwebapp.service;

/**
 *
 * @author emebp
 */
public class IMCService {

    public double calcularIMC(double peso, double estatura) {
        return peso / (estatura * estatura);
    }

    public String clasificarIMC(double imc) {
        if (imc < 18.5) {
            return "Bajo peso";
        } else if (imc < 25) {
            return "Peso normal";
        } else if (imc < 30) {
            return "Sobrepeso";
        } else {
            return "Obesidad";
        }
    }

    public boolean edadValida(int edad) {
        return edad >= 15;
    }

    public boolean estaturaValida(double estatura) {
        return estatura >= 1.0 && estatura <= 2.5;
    }

    public boolean pesoValido(double peso) {
        return peso > 0;
    }
}
