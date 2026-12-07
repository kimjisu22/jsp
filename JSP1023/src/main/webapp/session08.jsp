<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Session</title>
</head>
<body>
	<h4>----- 세션 유효 시간 변경 전 -----</h4>
	<%
		String sessin_id=session.getId();
	
		long last_time=session.getCreationTime();
		
		long start_time=session.getCreationTime();
		
		long used_time=(last_time - start_time) / 60000;
		
		out.println("세션 아이디 : " + sessin_id + "<br>");
		out.println("요청 시작 시간 : " + start_time + "<br>");
		out.println("요청 마지막 시간 : " + last_time + "<br>");
		out.println("웹 사이트의 경과 시간 : " + used_time + "<br>");
	%>
	
	
	<form action="session01.jsp" method="POST">
		<p> <input type="submit" value="처음으로 다시 가기">
	</form>
</body>
</html>