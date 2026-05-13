<%-- 
    Document   : processAuthor
    Author     : iffah
--%>

<%@page import="java.sql.*"%>
<jsp:useBean id="myAuthor" class="lab6.com.Author" scope="page" />
<jsp:setProperty name="myAuthor" property="*" />
<%
    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/CSA3023", "root", "");
        String sql = "INSERT INTO author VALUES (?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, myAuthor.getAuthno());
        ps.setString(2, myAuthor.getName());
        ps.setString(3, myAuthor.getAddress());
        ps.setString(4, myAuthor.getCity());
        ps.setString(5, myAuthor.getState());
        ps.setString(6, myAuthor.getZip());
        ps.executeUpdate();
        out.println("Record Saved Successfully!");
        con.close();
    } catch (Exception e) {
        out.println(e);
    }
%>
