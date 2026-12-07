<%@ page import="java.sql.*" %>
<%
	Connection conn = null;

	String url="jdbc:mysql://localhost:3306/jspbook?useSSL=false";
	String user="root";
	String password="#mysql123";
	
	Class.forName("com.mysql.jdbc.Driver");
	conn=DriverManager.getConnection(url, user, password);
%>