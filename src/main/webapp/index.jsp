 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Registration Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url("https://static.vecteezy.com/system/resources/thumbnails/030/476/053/small_2x/background-for-productgraphy-ai-generated-photo.jpg") no-repeat;
            background-size:cover;
            padding: 40px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        form {
            background: transparent;
            width: 400px;
            margin: auto;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #aaa;
        }
        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
        }
        input, textarea {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            margin-top: 15px;
            width: 100%;
            padding: 10px;
            background: transparent;
           
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

    <h2>Student Registration Form</h2>

    <!-- The form action should match your servlet URL pattern -->
    <form action="StudentServlet.jsp" method="post">
        <label for="sid">Student ID:</label>
        <input type="text" id="sid" name="sid" required>

        <label for="sname">Student Name:</label>
        <input type="text" id="sname" name="sname" required>

        <label for="sage">Age:</label>
        <input type="number" id="sage" name="sage" required>

        <label for="sfathername">Father's Name:</label>
        <input type="text" id="sfathername" name="sfathername" required>

        <label for="smothername">Mother's Name:</label>
        <input type="text" id="smothername" name="smothername" required>

        <label for="semail">Email:</label>
        <input type="email" id="semail" name="semail" required>
        
        <label for="coursedetails">Course Details:</label>
        <input type="text" id="coursedetails" name="coursedetails" required>

        <label for="address">Address:</label>
        <textarea id="address" name="address" rows="3" required></textarea>

        <button type="submit">Submit</button>
        
    </form>

</body>
</html>