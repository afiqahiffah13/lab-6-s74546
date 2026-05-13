<%-- 
    Document   : displayStudent
    Author     : iffah
--%>

<%@ page import="java.sql.*" %>

<html>
    <head>
        <title>Display Student</title>
    </head>
    <body>

        <h2>Student Records</h2>

        <table border="1">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Program</th>
                <th>Address</th>
            </tr>

            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");

                    Connection conn = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3307/CSA3023",
                            "root", ""
                    );

                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM Student");

                    while (rs.next()) {
            %>

            <tr>
                <td><%= rs.getString("stuid")%></td>
                <td><%= rs.getString("stuname")%></td>
                <td><%= rs.getString("stuprogram")%></td>
                <td><%= rs.getString("address")%></td>
            </tr>

            <%
                    }

                    conn.close();

                } catch (Exception e) {
                    out.println(e);
                }
            %>

        </table>

    </body>
</html>
