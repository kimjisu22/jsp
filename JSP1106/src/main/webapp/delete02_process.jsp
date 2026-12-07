<%@ page contentType="text/html; charset=utf-8" %>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>Database SQL</title>
</head>
<body>
	<%@ include file="dbconn.jsp" %>
	<%
		request.setCharacterEncoding("utf-8");
		
		String id=request.getParameter("id");
		String passwd=request.getParameter("passwd");
		String name=request.getParameter("name");
		
		ResultSet rs = null;
		PreparedStatement psmt = null;
		
		try {
			String sql="SELECT id, passwd FROM Member WHERE id=?";
			psmt=conn.prepareStatement(sql);
			psmt.setString(1, id);
			rs = psmt.executeQuery();
			
			if (rs.next()) {
				String rId=rs.getString("id");
				String rPasswd=rs.getString("passwd");
			
				if(id.equals(rId) && passwd.equals(rPasswd)) {
					sql="DELETE FROM Member WHERE id=? AND passwd=?";
					psmt=conn.prepareStatement(sql);
					psmt.setString(1, id);
					psmt.setString(2, passwd);
					psmt.executeUpdate();
					out.println("Member테이블에서 데이터를 삭제했습니다.");
				} else 
					out.println("일치하는 비밀번호가 아닙니다.");
			} else
				out.println("Member테이블에 일치하는 아이디가 없습니다.");
		} catch (SQLException ex) {
			out.println("SQLException: " + ex.getMessage());
		} finally {
			if (rs!=null)
				rs.close();
			if (psmt!=null)
				psmt.close();
			if (conn!=null)
				conn.close();
		}
		%>
</body>
</html>