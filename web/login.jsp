<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<html>
<head>
    <title>Login Status</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* full screen height */
            background: linear-gradient(to right, #ffecd2, #fcb69f); /* soft gradient */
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
    String loginId = request.getParameter("loginId"); // email or username
    String password = request.getParameter("password");

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/lavenderplanners",
        "root",
        ""
    );

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM users WHERE (email=? OR username=?) AND password=?"
    );

    ps.setString(1, loginId);
    ps.setString(2, loginId);
    ps.setString(3, password);

    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
%>
        <div class="message-box success">🎉 Login successful!</div>
<%
    } else {
%>
        <div class="message-box error">❌ Invalid email/username or password</div>
<%
    }

} catch (Exception e) {
%>
    <div class="message-box error"><%= e %></div>
<%
}
%>
</body>
</html>
