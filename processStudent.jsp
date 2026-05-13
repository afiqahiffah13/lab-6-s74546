<%-- 
    Document   : newjsp
    Author     : iffah
--%>

<%@page import="java.sql.*"%>
<%@page import="lab6.com.Book"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:useBean id="stud" class="lab6.com.Book" scope="page" />
<jsp:setProperty name="stud" property="*" />

<!DOCTYPE html>
<html>
    <head>
        <title>Processing...</title>
    </head>
    <body>
        <%
            // Semakan Null dan Validasi format
            if (stud.getStuno() == null || stud.getStuno().equals("INVALID")) {
                response.sendRedirect("errorStudent.jsp");
            } else {
                Connection con = null;
                PreparedStatement ps = null;
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3307/CSA3023", "root", "");

                    // Pastikan table student ada 4 kolum: stuid, stuname, stuprogram, address
                    String sql = "INSERT INTO student (stuid, stuname, stuprogram, address) VALUES (?, ?, ?, ?)";
                    ps = con.prepareStatement(sql);

                    ps.setString(1, stud.getStuno());
                    ps.setString(2, stud.getStuname());
                    ps.setString(3, stud.getStuprogram());
                    ps.setString(4, request.getParameter("address")); // Ambil address dari form

                    int row = ps.executeUpdate();
                    if (row > 0) {
                        out.println("<h2 style='color:green;'>Success! Record Saved.</h2>");
                        out.println("<a href='queryStudent.jsp'>View List</a>");
                    }
                } catch (Exception e) {
                    out.println("<h2 style='color:red;'>Database Error: " + e.getMessage() + "</h2>");
                } finally {
                    if (ps != null) {
                        ps.close();
                    }
                    if (con != null) {
                        con.close();
                    }
                }
            }
        %>
    </body>
</html>