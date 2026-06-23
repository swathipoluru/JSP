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
        
        div{
        padding-top:250px;
        }
</style>
</head>

<body >

<center>
<% 
try{
int sid=Integer.parseInt(request.getParameter("sid"));
String sname=request.getParameter("sname");
int sage=Integer.parseInt(request.getParameter("sage"));
String sfathername=request.getParameter("sfathername");
String smothername=request.getParameter("smothername");
String semail=request.getParameter("semail");
String coursedetails=request.getParameter("coursedetails");
String address=request.getParameter("address");




String query="insert into student values(?,?,?,?,?,?,?,?) ";


	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection connection=DriverManager.getConnection("jdbc:mysql://localhost:3306/student1","root","123456");
	
	PreparedStatement preparedstatement=connection.prepareStatement(query);
	
	preparedstatement.setInt(1, sid);
	preparedstatement.setString(2, sname);
	preparedstatement.setInt(3, sage);
	preparedstatement.setString(4,sfathername );
	preparedstatement.setString(5, smothername);
	preparedstatement.setString(6, semail); 
	preparedstatement.setString(7, coursedetails);
	preparedstatement.setString(8, address);

	int row=preparedstatement.executeUpdate();
	System.out.println(row + " inserted..............");
}
catch(Exception e){
//	e.printStackTrace();/
	e.printStackTrace();
}

%>
<div>
<h1 >student inserted</h1>
 <form action="selectallstudents.jsp" method="post">
        <button type="submit">Show Students</button>
    </form>
    </div>
    </center>

</body>
</html>