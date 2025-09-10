<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="kr.sparta.practical2_starter.Menu" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>메뉴 목록</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 30px;
        }
        .menu-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .menu-table th,
        .menu-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
        }
        .menu-table th {
            background-color: #f8f9fa;
            font-weight: 600;
            color: #333;
        }
        .menu-table tr:hover {
            background-color: #f8f9fa;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            margin-right: 5px;
            transition: background-color 0.3s ease;
        }
        .btn-edit {
            background-color: #28a745;
            color: white;
        }
        .btn-edit:hover {
            background-color: #218838;
        }
        .btn-delete {
            background-color: #dc3545;
            color: white;
        }
        .btn-delete:hover {
            background-color: #c82333;
        }
        .btn-primary {
            background-color: #007bff;
            color: white;
            padding: 12px 24px;
            margin-bottom: 20px;
        }
        .btn-primary:hover {
            background-color: #0056b3;
        }
        .navigation {
            text-align: center;
            margin-top: 20px;
        }
        .navigation a {
            color: #007bff;
            text-decoration: none;
            margin: 0 10px;
        }
        .navigation a:hover {
            text-decoration: underline;
        }
        .no-data {
            text-align: center;
            color: #666;
            padding: 40px;
            font-size: 18px;
        }
        .spicy-mild { color: #28a745; font-weight: bold; }
        .spicy-medium { color: #ffc107; font-weight: bold; }
        .spicy-hot { color: #fd7e14; font-weight: bold; }
        .spicy-very-hot { color: #dc3545; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container">
        <h1>📋 메뉴 목록</h1>
        
        <div style="text-align: center;">
            <button class="btn btn-primary" onclick="navigateTo('form')">새 메뉴 등록</button>
        </div>

        <%
            List<Menu> menus = (List<Menu>) request.getAttribute("menus");
            if (menus == null || menus.isEmpty()) {
        %>
        <div class="no-data">
            <p>아직 등록된 메뉴가 없습니다.</p>
            <p>새 메뉴를 등록해보세요!</p>
        </div>
        <%
            } else {
        %>
        <table class="menu-table">
            <thead>
                <tr>
                    <th>메뉴 이름</th>
                    <th>맵기</th>
                    <th>가격</th>
                    <th>작업</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (Menu menu : menus) {
                        String spicyClass = "";
                        switch(menu.getSpicy()) {
                            case "순한맛": spicyClass = "spicy-mild"; break;
                            case "중간맛": spicyClass = "spicy-medium"; break;
                            case "매운맛": spicyClass = "spicy-hot"; break;
                            case "아주매운맛": spicyClass = "spicy-very-hot"; break;
                        }
                %>
                <tr>
                    <td><%= menu.getName() %></td>
                    <td><span class="<%= spicyClass %>"><%= menu.getSpicy() %></span></td>
                    <td><%= String.format("%,d원", menu.getPrice()) %></td>
                    <td>
                        <button class="btn btn-edit" onclick="editMenu(<%= menu.getId() %>)">수정</button>
                        <button class="btn btn-delete" onclick="deleteMenu(<%= menu.getId() %>, '<%= menu.getName() %>')">삭제</button>
                    </td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
        <%
            }
        %>

        <div class="navigation">
            <a href="javascript:void(0)" onclick="navigateTo('index')">홈</a>
            <a href="javascript:void(0)" onclick="navigateTo('form')">메뉴 등록</a>
        </div>
    </div>

    <script src="/js/menu-utils.js"></script>
    <script>
        // 페이지 로드 시 메뉴 매니저 초기화
        window.addEventListener('load', function() {
            if (typeof menuManager !== 'undefined') {
                menuManager.fetchMenusFromServer();
            }
        });
    </script>
</body>
</html>
