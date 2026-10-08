<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.oreilly.servlet.*"%>
<%@ page import="com.oreilly.servlet.multipart.*"%>
<%@ page import="java.util.*"%>
<%@ page import="java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>processFile.jsp</title>
</head>
<body>
	<%
		MultipartRequest multi = new MultipartRequest(request, "c:\\upload", 5 * 1024 * 1024, "utf-8", new DefaultFileRenamePolicy());
		
	%>

<table border="1">
	<tr>
		<th width="100">이름</th>
		<th width="100">제목</th>
		<th width="150">파일</th>
	</tr>
	<%
	for (int i=1; i<=3; i++) {
		String name = multi.getParameter("name" + i);
		String title = multi.getParameter("title" + i);
		String fileName = multi.getFilesystemName("filename" + i);
		
	%>
    <tr>
        <td><%= name %></td>
    	<td><%= title %></td>
    	<td><%= fileName %></td>
	</tr>
	
	<%
	}
	%>
	 


</table>
</body>
</html>