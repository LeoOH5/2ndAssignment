<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="ko">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>메뉴 관리 시스템</title>
    <style>
      body {
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 20px;
        background-color: #f5f5f5;
      }
      .container {
        max-width: 800px;
        margin: 0 auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
      }
      h1 {
        color: #333;
        text-align: center;
        margin-bottom: 30px;
      }
      .menu-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-top: 30px;
      }
      .menu-card {
        background: #fff;
        border: 2px solid #e0e0e0;
        border-radius: 8px;
        padding: 20px;
        text-align: center;
        transition: all 0.3s ease;
        cursor: pointer;
      }
      .menu-card:hover {
        border-color: #007bff;
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(0, 123, 255, 0.2);
      }
      .menu-card a {
        text-decoration: none;
        color: #333;
        font-weight: 500;
      }
      .menu-card h3 {
        margin: 0 0 10px 0;
        color: #007bff;
      }
      .menu-card p {
        margin: 5px 0;
        color: #666;
      }
    </style>
  </head>
  <body>
    <div class="container">
      <h1>🍽️ 메뉴 관리 시스템</h1>
      <p style="text-align: center; color: #666; margin-bottom: 30px">
        메뉴를 등록하고 관리할 수 있는 시스템입니다.
      </p>

      <div class="menu-grid">
        <div class="menu-card" onclick="navigateTo('form')">
          <h3>📝 메뉴 등록</h3>
          <p>새로운 메뉴를 등록합니다</p>
        </div>

        <div class="menu-card" onclick="navigateTo('list')">
          <h3>📋 메뉴 목록</h3>
          <p>등록된 메뉴를 확인하고 관리합니다</p>
        </div>
      </div>
    </div>

    <script src="/js/menu-utils.js"></script>
    <script>
      // 페이지 로드 시 메뉴 매니저 초기화
      window.addEventListener("load", function () {
        if (typeof menuManager !== "undefined") {
          menuManager.fetchMenusFromServer();
        }
      });
    </script>
  </body>
</html>
