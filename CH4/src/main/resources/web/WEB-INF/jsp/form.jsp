<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>메뉴 등록</title>
</head>
<body>
<h1>메뉴 등록</h1>

<% String error = (String) request.getAttribute("error"); %>
<% if (error != null) { %>
<p style="color: red;"><%= error %></p>
<% } %>

<form method="post" action="<%= request.getContextPath() %>/menu">
    <div>
        <label>메뉴 이름
            <input type="text" name="name" required />
        </label>
    </div>

    <div>
        <label>맵기
            <select name="spicy" required>
                <option value="mild">mild</option>
                <option value="medium">medium</option>
                <option value="hot">hot</option>
            </select>
        </label>
    </div>

    <div>
        <label>가격(원)
            <input type="number" name="price" min="0" step="100" required />
        </label>
    </div>

    <button type="submit">등록</button>
    <a href="<%= request.getContextPath() %>/menu?action=list">목록</a>
</form>
</body>
</html>
