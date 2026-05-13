<%-- 
    Document   : SampleInsertionRecord
    Author     : iffah
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Task 1</title>
    </head>
    <body>
        <h1>Lab 6- Task 1- Sample Insertion records into MySQL through JSP’s page.</h1>
        <%
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/CSA3023", "root", "");
                Statement st = con.createStatement();
                String sql = "INSERT INTO FirstTable VALUES ('Welcome to access MySQL database with JSP...!')";
                int i = st.executeUpdate(sql);
                if (i > 0) {
                    out.println("<h3>Data successfully inserted!</h3>");
                }
                con.close();
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        %>
    </body>
</html>