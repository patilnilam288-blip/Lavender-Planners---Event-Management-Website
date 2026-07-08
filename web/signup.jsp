<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<html>
<head>
    <title>Signup Status</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background: linear-gradient(to right, #c9ffbf, #ffafbd);
        }
        .message-box {
            text-align: center;
            padding: 40px 60px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            background: white;
            font-size: 24px;
            color: #333;
            animation: fadeIn 1s ease-in-out;
        }
        .success {
            color: green;
        }
        .error {
            color: red;
        }

        @keyframes fadeIn {
            0% {opacity: 0; transform: scale(0.8);}
            100% {opacity: 1; transform: scale(1);}
        }
    </style>
</head>
<body>
<%
try {
    int age = Integer.parseInt(request.getParameter("Age"));
    String name = request.getParameter("fullname");
    String dob = request.getParameter("DOB");
    String email = request.getParameter("email");
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/lavenderplanners",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "INSERT INTO users (name, age, dob, email, username, password) VALUES (?,?,?,?,?,?)"
    );

    ps.setString(1, name);
    ps.setInt(2, age);
    ps.setString(3, dob);
    ps.setString(4, email);
    ps.setString(5, username);
    ps.setString(6, password);

    ps.executeUpdate();
%>
    <div class="message-box success">🎉 Signup successful!</div>
<%
} 
catch (SQLIntegrityConstraintViolationException e) {
    String msg = "Duplicate entry error.";
    if (e.getMessage().contains("email")) {
        msg = "❌ Email already registered. Please use another email.";
    } else if (e.getMessage().contains("username")) {
        msg = "❌ Username already taken. Try another.";
    }
%>
    <div class="message-box error"><%= msg %></div>
<%
} 
catch (Exception e) {
%>
    <div class="message-box error"><%= e %></div>
<%
}
%>
</body>
</html>
