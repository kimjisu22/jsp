<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %> <!-- sql import  -->
	<% 
		Connection conn = null;
		
		try{
			String url="jdbc:mysql://localhost:3306/jspbook?useSSL=false";
			String user="root";
			String password="#mysql123";
			
			Class.forName("com.mysql.jdbc.Driver"); // jdbc드라이버 로딩
			conn=DriverManager.getConnection(url, user, password); // 데이터베이스 접속을 위한 Connection객체 생성
		
		} catch(SQLException ex) {
			out.println("데이터베이스 연결이 실패했습니다.<br>");
			out.println("SQLException: " + ex.getMessage());
		}
	%>