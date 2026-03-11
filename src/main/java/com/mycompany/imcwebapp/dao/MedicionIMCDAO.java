/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.imcwebapp.dao;

import com.mycompany.imcwebapp.model.MedicionIMC;
import com.mycompany.imcwebapp.util.ConexionDB;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author emebp
 */
public class MedicionIMCDAO {

    public boolean guardarMedicion(MedicionIMC medicion) {
        String sql = "INSERT INTO mediciones_imc (id_usuario, peso, imc, fecha_medicion) VALUES (?, ?, ?, ?)";

        try (Connection conn = ConexionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, medicion.getIdUsuario());
            ps.setDouble(2, medicion.getPeso());
            ps.setDouble(3, medicion.getImc());
            ps.setDate(4, medicion.getFechaMedicion());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<MedicionIMC> listarPorUsuario(int idUsuario) {
        List<MedicionIMC> lista = new ArrayList<>();
        String sql = "SELECT * FROM mediciones_imc WHERE id_usuario = ? ORDER BY fecha_medicion DESC, id_medicion DESC";

        try (Connection conn = ConexionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    MedicionIMC medicion = new MedicionIMC();
                    medicion.setIdMedicion(rs.getInt("id_medicion"));
                    medicion.setIdUsuario(rs.getInt("id_usuario"));
                    medicion.setPeso(rs.getDouble("peso"));
                    medicion.setImc(rs.getDouble("imc"));
                    medicion.setFechaMedicion(rs.getDate("fecha_medicion"));

                    lista.add(medicion);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    public MedicionIMC obtenerUltimaMedicion(int idUsuario) {
        String sql = "SELECT * FROM mediciones_imc WHERE id_usuario = ? ORDER BY fecha_medicion DESC, id_medicion DESC LIMIT 1";

        try (Connection conn = ConexionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, idUsuario);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    MedicionIMC medicion = new MedicionIMC();
                    medicion.setIdMedicion(rs.getInt("id_medicion"));
                    medicion.setIdUsuario(rs.getInt("id_usuario"));
                    medicion.setPeso(rs.getDouble("peso"));
                    medicion.setImc(rs.getDouble("imc"));
                    medicion.setFechaMedicion(rs.getDate("fecha_medicion"));
                    return medicion;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }
}