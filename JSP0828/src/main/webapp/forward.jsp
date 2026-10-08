<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <!-- forward 는 현재 jsp 페이지에서 다른 페이지로 이동하는 태그 현재 forward.jsp에서 forward 를 만나면 그 전까지 출력 버퍼에 저장되어 있던 내용을 모두 삭제하고 forward 액션태그에 설정된 페이지로 이동 -->
    <!-- forward Page 를 사용했으니 실행시킬 때는 forward_date.jsp를 실행시켜야함 -->
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Action Tag</title>
</head>
<body>
	<h2>forward 액션 태그</h2>
	<jsp:forward page="forward_date.jsp" />
	<p> ---------------------------
</body>
</html>