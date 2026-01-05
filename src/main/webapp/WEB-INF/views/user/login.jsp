<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script>
function login() {
	if (document.querySelector("input[name='id']").value == '') {
		alert('아이디를 입력해 주세요');
		return;
	}
	if (document.querySelector("input[name='password']").value == '') {
		alert('비밀번호를 입력해 주세요');
		return;
	}
	document.querySelector("#loginForm").submit();	
}
</script>
</head>
<body>
<h1>로그인</h1>
<form id="loginForm" action="login" method="post">
<table border="1">
<tr>
	<td>아이디</td>
	<td><input type="text" name="id"></td>
</tr>
<tr>
	<td>비밀번호</td>
	<td><input type="password" name="password"></td>
</tr>
<tr>
	<td colspan="2"><input type="button" value="로그인" onclick="login()"></td>
</tr>
</table>
</form>
</body>
</html>