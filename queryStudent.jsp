<%-- 
    Document   : queryStudent
    Created on : 13 May 2026, 3:05:55?pm
    Author     : iffah
--%>

<%@page import="java.sql.*"%>
<html>
    <head>
        <style>
            table {
                border-collapse: collapse;
                width: 50%;
            }
            th, td {
                border: 1px solid black;
                padding: 8px;
                text-align: left;
            }
            th {
                background-color: #f2f2f2;
            }
        </style>
    </head>
    <body>
        <h1>Lab 6- Task 4: Retrieving record via JSP Page</h1>
        <table>
            <tr>
                <th>Student ID</th><th>Name</th><th>Program</th>
            </tr>
            <%
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/CSA3023", "root", "");
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM student");
                    while (rs.next()) {
                        out.println("<tr><td>" + rs.getString(1) + "</td><td>" + rs.getString(2) + "</td><td>" + rs.getString(3) + "</td></tr>");
                    }
                    con.close();
                } catch (Exception e) {
                    out.println(e);
                }
            %>
        </table>
    </body>
</html>