<%@ page import="java.sql.*" %>
<%
String clientName = request.getParameter("client_name");
String phone = request.getParameter("phone_number");
String email = request.getParameter("email");
String event = request.getParameter("selected_event");
String date = request.getParameter("event_date");
String venue = request.getParameter("event_venue");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/lavenderplanners","root","");

    PreparedStatement ps = con.prepareStatement(
      "INSERT INTO clients(client_name,phone_number,email,selected_event,event_date,event_venue) VALUES(?,?,?,?,?,?)");

    ps.setString(1, clientName);
    ps.setString(2, phone);
    ps.setString(3, email);
    ps.setString(4, event);

    if(date != null && !date.isEmpty()){
        ps.setDate(5, java.sql.Date.valueOf(date));
    } else {
        ps.setNull(5, java.sql.Types.DATE);
    }

    ps.setString(6, venue);

    ps.executeUpdate();
    con.close();
%>

<script>
localStorage.setItem("clientName", "<%= clientName %>");
localStorage.setItem("phone", "<%= phone %>");
localStorage.setItem("email", "<%= email %>");
localStorage.setItem("eventName", "<%= event %>");
localStorage.setItem("eventDate", "<%= date %>");
localStorage.setItem("eventVenue", "<%= venue %>");

window.location.href="demo.html";
</script>

<%
}catch(Exception e){
    response.sendRedirect("demo.html");
}
%>