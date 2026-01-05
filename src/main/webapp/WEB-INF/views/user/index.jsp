<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>회원 목록</h1>
<c:if test="${empty loginSess }">
<input type="button" onclick="location.href='/test/user/login'" value="로그인">
<input type="button" onclick="location.href='/test/user/insert'" value="회원가입">
</c:if>
<c:if test="${!empty loginSess }">
<input type="button" onclick="location.href='/test/user/logout'" value="로그아웃">
<input type="button" onclick="location.href='/test/user/mypage'" value="마이페이지">
</c:if>
<table border="1">
	<tr>
		<th>번호</th>
		<th>아이디</th>
		<th>성별</th>
		<th>가입일</th>
	</tr>
	<c:forEach var="vo" items="${userList }">
	<tr>
		<td>${vo.userno }</td>
		<td>${vo.id }</td>
		<td><!-- ${vo.gender == 1 ? '남자' : '여자' } -->${vo.genderName }</td>
		<td><fmt:formatDate value="${vo.registdate }" pattern="yyyy-MM-dd"/></td>
	</tr>
	</c:forEach>
</table>

</body>
</html>