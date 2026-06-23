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
            background: url("https://eskipaper.com/images/background-pictures-8.jpg") no-repeat;
            background-size:cover;
            padding: 40px;
        }
        .logo1{
        padding-top:250px;
        }
    </style>    
       
</head>
<body>

<% 

try{
		
		String query="select * from student";
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection connection=DriverManager.getConnection("jdbc:mysql://localhost:3306/student1","root","123456");
		
		PreparedStatement preparedstatement=connection.prepareStatement(query);
		

		ResultSet row=preparedstatement.executeQuery();
		%>
		<center>
		<h1 style="color:red">student details</h1>
		<table border='1'>
		<thead>
		<tr>
		<th>Student Id</th>
		<th>Name</th>
		<th>Age</th>
		<th>father</th>
		<th>Mother</th>
		<th>Email</th>
		<th>Course</th>
		<th>Address</th>
		</tr>
		</thead>
	
		
		<% 
		while(row.next()) {
			%>
			
			
		<tr>
			<td> <%=row.getInt(1)%> </td>
			<td><%=row.getString(2)%></td>
			<td><%=row.getInt(3)%></td>
			<td><%=row.getString(4)%></td>
		     <td><%= row.getString(5)%></td>
		     <td><%= row.getString(6)%></td>
			<td><%=row.getString(7)%></td>
		     <td><%= row.getString(8)%></td>
		     </tr>
		<%
		}
%>
		</table>
	
		</center>
		<% 
	
}catch(Exception e){
e.getMessage();
}
%>

<div class="logo1">
    <h2 style="color:white">Update Student by ID</h2>

    <form action="UpdateStudent.jsp" method="post">
        <label for="sid">Enter Student ID:</label>
        <input type="text" id="sid" name="sid" required>

        <label for="sname">New Name:</label>
        <input type="text" id="sname" name="sname">
            
        <button type="submit">Update Student</button>
    </form>
    </div>

</body>
</html>