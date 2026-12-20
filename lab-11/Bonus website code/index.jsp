<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<h2 align="center"><font color="#FF00FF"><strong>Select query in JSP</strong></font></h2>
		<table align="center" cellpadding="4" cellspacing="4">
			<tr>
			</tr>
			<tr bgcolor="#008000">
				<td><b>ID</b></td>
                <td><b>Username</b></td>
                <td><b>Password</b></td>
            </tr>
            <%
            	Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://127.0.0.1:50259/test1?" + "user=root&password=password");
                Statement instr = con.createStatement();
                String sql = "SELECT * FROM people";
                ResultSet rs = instr.executeQuery(sql);
                try {
                    while (rs.next()) {
            %>
            <tr bgcolor="#8FBC8F">
                <td><%=rs.getString("user_id")%></td>
                <td><%=rs.getString("username")%></td>
                <td><%=rs.getString("password")%></td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
		</table>
</body>
</html>