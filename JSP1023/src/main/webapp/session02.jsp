<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Session</title>
</head>
<body>
	<%
		String user_id=(String) session.getAttribute("userID");
		String user_pw=(String) session.getAttribute("userPW");
		
		out.println("설정된 세션의 속성 값 [1] : " + user_id + "<br>");
		out.println("설정된 세션의 속성 값 [2] : " + user_pw);
	%>
	<form action="session03.jsp" method="POST">
		<p> <input type="submit" value="다음">
	</form>
</body>
</html>