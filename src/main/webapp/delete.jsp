<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: url("https://wallpapertag.com/wallpaper/full/0/6/5/192341-download-blue-and-black-background-2560x1600.jpg") no-repeat center center fixed;
    background-size: cover;
    color: white;
    text-align: center;
    padding-top: 150px;
}
h2 {
    margin-bottom: 20px;
    color: #fff;
}
form {
    background-color: rgba(0, 0, 0, 0.6);
    width: 350px;
    margin: auto;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 0 10px #000;
}
input[type="text"] {
    width: 90%;
    padding: 8px;
    margin-bottom: 15px;
    border-radius: 5px;
    border: none;
}
button {
    background-color: crimson;
    color: white;
    padding: 8px 20px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}
button:hover {
    background-color: #ff5555;
}
.message {
    margin-top: 20px;
    font-weight: bold;
}
</style>
</head>
<body>

<%
int sid=Integer.parseInt(request.getParameter("sid"));
//String sname=request.getParameter("sname");

String query="delete from student where sid=?";

try {
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection connection=DriverManager.getConnection("jdbc:mysql://localhost:3306/student1","root","123456");
	
	PreparedStatement preparedstatement=connection.prepareStatement(query);
	
//	preparedstatement.setString(1, sname);
	preparedstatement.setInt(1, sid);
	
	
	
	int row=preparedstatement.executeUpdate();
	System.out.println(row + " one row deleted..................."
			+ "");
}
catch(Exception e){

	e.printStackTrace();
}


%>

<h2>Search By Id</h2>

<form action="SearchById.jsp" method="get">
    <label for="sid">Enter Student ID:</label><br>
    <input type="text" id="sid" name="sid" placeholder="Enter student ID" required>
    <br>
    <button type="submit">Submit</button>
</form>


</body>
</html>
