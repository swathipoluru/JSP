<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
body {
            font-family: Arial, sans-serif;
            background: url("https://wallpapertag.com/wallpaper/full/0/6/5/192341-download-blue-and-black-background-2560x1600.jpg") no-repeat;
            background-size:cover;
            padding: 40px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        form {
            background-color: transparent;
            width: 400px;
            margin: auto;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #aaa;
        }
        .logo2{
        padding-top:250px;
        }
</style>

</head>
<body>
<%
int sid=Integer.parseInt(request.getParameter("sid"));
String sname=request.getParameter("sname");

String query="update student set sname=? where sid=? ";

try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection connection=DriverManager.getConnection("jdbc:mysql://localhost:3306/student1","root","123456");
	
	PreparedStatement preparedstatement=connection.prepareStatement(query);
	
	preparedstatement.setString(1, sname);
	preparedstatement.setInt(2, sid);
	
	
	
	int row=preparedstatement.executeUpdate();
	System.out.println(row + "  row updated..................."
			+ "");
}
catch(Exception e){

	e.printStackTrace();
}


%>
<div id="logo2">

    <h2 style="color:white">Delete Student by ID</h2>

    <form action="delete.jsp" method="post">
        <label for="sid">Enter Student ID:</label>
        <input type="text" id="sid" name="sid" required>

        <button type="submit">Delete Student</button>
    </form>
    </div>


</body>
</html>