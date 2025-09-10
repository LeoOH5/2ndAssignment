<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="kr.sparta.practical2_starter.Menu" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>메뉴 목록</title>
</head>
<body>
<h1>메뉴 목록</h1>
<p>
    <a href="<%= request.getContextPath() %>/menu?action=form">메뉴 등록</a>
    |
    <a href="<%= request.getContextPath() %>/menu?action=home">홈</a>
</p>

<%
    List<Menu> menus = (List<Menu>) request.getAttribute("menus");
    if (menus == null) {
%>
<p>표시할 데이터가 없습니다. 상단의 [메뉴 등록]을 눌러 추가해 보세요.</p>
<%
} else if (menus.isEmpty()) {
%>
<p>아직 등록된 메뉴가 없습니다.</p>
<%
} else {
%>
<table border="1" cellpadding="8" cellspacing="0">
    <thead>
    <tr>
        <th>이름</th>
        <th>맵기</th>
        <th>가격(원)</th>
    </tr>
    </thead>
    <tbody>
    <%
        for (Menu m : menus) {
    %>
    <tr>
        <td><%= m.getName() %></td>
        <td><%= m.getSpicy() %></td>
        <td><%= m.getPrice() %></td>
    </tr>
    <%
        }
    %>
    </tbody>
</table>
<%
    }
%>
</body>
</html>
