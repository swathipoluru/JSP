<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>
</head>
<body>
<%
try {
    
    String sid = request.getParameter("sid");

    if (sid != null && !sid.trim().isEmpty()) {
        int id = Integer.parseInt(sid);

        String query = "SELECT * FROM student WHERE sid = ?";
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection connection = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/student1", "root", "123456");
        PreparedStatement ps = connection.prepareStatement(query);
        ps.setInt(1, id);  
        ResultSet rs = ps.executeQuery();
%>

<center>
    <h1 style="color:red;">Student Details</h1>
    <table border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>Student Id</th>
                <th>Name</th>
                <th>Age</th>
                <th>Father</th>
                <th>Mother</th>
                <th>Email</th>
                <th>Course</th>
                <th>Address</th>
            </tr>
        </thead>
        <tbody>
        <%
            boolean found = false;
            while (rs.next()) {
                found = true;
        %>
            <tr>
                <td><%= rs.getInt(1) %></td>
                <td><%= rs.getString(2) %></td>
                <td><%= rs.getInt(3) %></td>
                <td><%= rs.getString(4) %></td>
                <td><%= rs.getString(5) %></td>
                <td><%= rs.getString(6) %></td>
                <td><%= rs.getString(7) %></td>
                <td><%= rs.getString(8) %></td>
            </tr>
        <%
            }
            if (!found) {
        %>
            <tr><td colspan="8" style="color:red;">No student found with ID: <%= id %></td></tr>
        <%
            }
            rs.close();
            ps.close();
            connection.close();
        } else {
            out.println("<p style='color:red;'>Please provide a student ID in the request (e.g. ?id=101).</p>");
        }
%>
        </tbody>
    </table>
</center>

<%
} catch (Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    e.printStackTrace();
}
%>
</body>
</html>
