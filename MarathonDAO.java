/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;

import java.sql.*;

public class MarathonDAO {

    public int saveRecord(Marathon m) {
        int status = 0;
        try {
            Connection con = Database.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO marathon (icNo, name, category) VALUES (?, ?, ?)");
            ps.setString(1, m.getIcNo());
            ps.setString(2, m.getName());
            ps.setString(3, m.getCategory());

            status = ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}
