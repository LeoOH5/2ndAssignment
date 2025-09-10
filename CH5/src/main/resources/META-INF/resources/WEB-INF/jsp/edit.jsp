<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="kr.sparta.practical2_starter.Menu" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>메뉴 수정</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 600px;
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
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: #333;
        }
        input, select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 5px;
            font-size: 16px;
            transition: border-color 0.3s ease;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #007bff;
        }
        .btn {
            background-color: #007bff;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            margin-right: 10px;
            transition: background-color 0.3s ease;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .btn-secondary {
            background-color: #6c757d;
        }
        .btn-secondary:hover {
            background-color: #545b62;
        }
        .btn-danger {
            background-color: #dc3545;
        }
        .btn-danger:hover {
            background-color: #c82333;
        }
        .error {
            color: #dc3545;
            margin-top: 10px;
            padding: 10px;
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            border-radius: 5px;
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
        .menu-info {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #007bff;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>✏️ 메뉴 수정</h1>

        <%
            Menu menu = (Menu) request.getAttribute("menu");
            if (menu == null) {
        %>
        <div class="error">메뉴를 찾을 수 없습니다.</div>
        <div class="navigation">
            <a href="javascript:void(0)" onclick="navigateTo('list')">목록으로 돌아가기</a>
        </div>
        <%
            } else {
        %>

        <div class="menu-info">
            <strong>수정할 메뉴:</strong> <%= menu.getName() %> (ID: <%= menu.getId() %>)
        </div>

        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %>
        <div class="error"><%= error %></div>
        <% } %>

        <form method="post" action="<%= request.getContextPath() %>/menu/update" id="editForm">
            <input type="hidden" name="id" value="<%= menu.getId() %>" />
            
            <div class="form-group">
                <label for="name">메뉴 이름</label>
                <input type="text" id="name" name="name" value="<%= menu.getName() %>" required />
            </div>

            <div class="form-group">
                <label for="spicy">맵기</label>
                <select id="spicy" name="spicy" required>
                    <option value="순한맛" <%= "순한맛".equals(menu.getSpicy()) ? "selected" : "" %>>순한맛</option>
                    <option value="중간맛" <%= "중간맛".equals(menu.getSpicy()) ? "selected" : "" %>>중간맛</option>
                    <option value="매운맛" <%= "매운맛".equals(menu.getSpicy()) ? "selected" : "" %>>매운맛</option>
                    <option value="아주매운맛" <%= "아주매운맛".equals(menu.getSpicy()) ? "selected" : "" %>>아주매운맛</option>
                </select>
            </div>

            <div class="form-group">
                <label for="price">가격 (원)</label>
                <input type="number" id="price" name="price" value="<%= menu.getPrice() %>" min="0" step="100" required />
            </div>

            <div style="text-align: center;">
                <button type="submit" class="btn">수정 완료</button>
                <button type="button" class="btn btn-secondary" onclick="navigateTo('list')">취소</button>
                <button type="button" class="btn btn-danger" onclick="deleteMenu(<%= menu.getId() %>, '<%= menu.getName() %>')">삭제</button>
            </div>
        </form>

        <%
            }
        %>

        <div class="navigation">
            <a href="javascript:void(0)" onclick="navigateTo('index')">홈</a>
            <a href="javascript:void(0)" onclick="navigateTo('list')">메뉴 목록</a>
        </div>
    </div>

    <script src="/js/menu-utils.js"></script>
    <script>
        // 폼 제출 시 로컬 스토리지 업데이트
        document.getElementById('editForm').addEventListener('submit', function(e) {
            const formData = new FormData(this);
            const menuData = {
                id: parseInt(formData.get('id')),
                name: formData.get('name'),
                spicy: formData.get('spicy'),
                price: parseInt(formData.get('price'))
            };

            // 로컬 스토리지에서 메뉴 목록 가져오기
            const storedMenus = JSON.parse(localStorage.getItem('menus') || '[]');
            
            // 해당 메뉴 업데이트
            const menuIndex = storedMenus.findIndex(menu => menu.id === menuData.id);
            if (menuIndex !== -1) {
                storedMenus[menuIndex] = menuData;
                localStorage.setItem('menus', JSON.stringify(storedMenus));
                console.log('로컬 스토리지에서 메뉴를 업데이트했습니다:', menuData);
            }
        });

        // 페이지 로드 시 메뉴 매니저 초기화
        window.addEventListener('load', function() {
            if (typeof menuManager !== 'undefined') {
                menuManager.fetchMenusFromServer();
            }
        });
    </script>
</body>
</html>
