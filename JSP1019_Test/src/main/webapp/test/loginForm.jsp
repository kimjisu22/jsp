<%@ page contentType="text/html; charset=UTF-8"%>
<html>
<head>
<title>loginForm.jsp</title>
<script type="text/javascript">
		function checkMember() {
			var regExpPasswd=/^[0-9a-zA-Z]([-_\.]?[0-9a-zA-Z]){8,12}]*$/;
			
			var passwd=form.passwd.value;
</script>
</head>
<body>
	<form method="post" action="loginForm_process.jsp">
		<p>아이디: <input type="text" name="id"></p>
		<p>비밀번호: <input type="password" name="pwd"></p>
		<p><input type="submit" value="전송">
	</form>
</body>
</html>