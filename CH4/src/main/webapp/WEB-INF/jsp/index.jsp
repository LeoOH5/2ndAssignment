<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>점심 메뉴 추천 - 홈</title>
</head>
<body>
<h1>점심 메뉴 추천</h1>
<ul>
    <li><a href="<%= request.getContextPath() %>/menu?action=form">메뉴 등록</a></li>
    <li><a href="<%= request.getContextPath() %>/menu?action=list">메뉴 목록</a></li>
</ul>
</body>
</html>
