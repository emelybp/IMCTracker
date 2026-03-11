/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.imcwebapp.model;

/**
 *
 * @author emebp
 */
import java.sql.Date;

public class MedicionIMC {
    private int idMedicion;
    private int idUsuario;
    private double peso;
    private double imc;
    private Date fechaMedicion;

    public MedicionIMC() {
    }

    public MedicionIMC(int idMedicion, int idUsuario, double peso, double imc, Date fechaMedicion) {
        this.idMedicion = idMedicion;
        this.idUsuario = idUsuario;
        this.peso = peso;
        this.imc = imc;
        this.fechaMedicion = fechaMedicion;
    }

    public MedicionIMC(int idUsuario, double peso, double imc, Date fechaMedicion) {
        this.idUsuario = idUsuario;
        this.peso = peso;
        this.imc = imc;
        this.fechaMedicion = fechaMedicion;
    }

    public int getIdMedicion() {
        return idMedicion;
    }

    public void setIdMedicion(int idMedicion) {
        this.idMedicion = idMedicion;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public double getPeso() {
        return peso;
    }

    public void setPeso(double peso) {
        this.peso = peso;
    }

    public double getImc() {
        return imc;
    }

    public void setImc(double imc) {
        this.imc = imc;
    }

    public Date getFechaMedicion() {
        return fechaMedicion;
    }

    public void setFechaMedicion(Date fechaMedicion) {
        this.fechaMedicion = fechaMedicion;
    }
}
