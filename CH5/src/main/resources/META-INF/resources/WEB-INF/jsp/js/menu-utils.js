// 메뉴 관리 시스템 JavaScript 유틸리티

class MenuManager {
  constructor() {
    this.storageKey = "menus";
    this.init();
  }

  init() {
    this.loadMenusFromStorage();
    this.setupEventListeners();
  }

  // 로컬 스토리지에서 메뉴 데이터 로드
  loadMenusFromStorage() {
    const storedMenus = localStorage.getItem(this.storageKey);
    if (storedMenus) {
      try {
        const menus = JSON.parse(storedMenus);
        console.log("로컬 스토리지에서 메뉴 데이터를 로드했습니다:", menus);
        return menus;
      } catch (error) {
        console.error("로컬 스토리지 데이터 파싱 오류:", error);
        return [];
      }
    }
    return [];
  }

  // 로컬 스토리지에 메뉴 데이터 저장
  saveMenusToStorage(menus) {
    try {
      localStorage.setItem(this.storageKey, JSON.stringify(menus));
      console.log("메뉴 데이터를 로컬 스토리지에 저장했습니다:", menus);
    } catch (error) {
      console.error("로컬 스토리지 저장 오류:", error);
    }
  }

  // 서버에서 메뉴 데이터 가져오기
  async fetchMenusFromServer() {
    try {
      const response = await fetch("/api/menus");
      if (response.ok) {
        const menus = await response.json();
        this.saveMenusToStorage(menus);
        return menus;
      } else {
        throw new Error("서버에서 메뉴 데이터를 가져올 수 없습니다.");
      }
    } catch (error) {
      console.error("서버에서 메뉴 데이터를 가져오는 중 오류:", error);
      return this.loadMenusFromStorage();
    }
  }

  // 메뉴 추가
  async addMenu(menuData) {
    try {
      const response = await fetch("/api/menus", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(menuData),
      });

      if (response.ok) {
        const newMenu = await response.json();
        const menus = this.loadMenusFromStorage();
        menus.push(newMenu);
        this.saveMenusToStorage(menus);
        return newMenu;
      } else {
        throw new Error("메뉴 추가에 실패했습니다.");
      }
    } catch (error) {
      console.error("메뉴 추가 오류:", error);
      throw error;
    }
  }

  // 메뉴 수정
  async updateMenu(id, menuData) {
    try {
      const response = await fetch(`/api/menus/${id}`, {
        method: "PUT",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify(menuData),
      });

      if (response.ok) {
        const updatedMenu = await response.json();
        const menus = this.loadMenusFromStorage();
        const index = menus.findIndex((menu) => menu.id === id);
        if (index !== -1) {
          menus[index] = updatedMenu;
          this.saveMenusToStorage(menus);
        }
        return updatedMenu;
      } else {
        throw new Error("메뉴 수정에 실패했습니다.");
      }
    } catch (error) {
      console.error("메뉴 수정 오류:", error);
      throw error;
    }
  }

  // 메뉴 삭제
  async deleteMenu(id) {
    try {
      const response = await fetch(`/api/menus/${id}`, {
        method: "DELETE",
      });

      if (response.ok) {
        const menus = this.loadMenusFromStorage();
        const filteredMenus = menus.filter((menu) => menu.id !== id);
        this.saveMenusToStorage(filteredMenus);
        return true;
      } else {
        throw new Error("메뉴 삭제에 실패했습니다.");
      }
    } catch (error) {
      console.error("메뉴 삭제 오류:", error);
      throw error;
    }
  }

  // 페이지 네비게이션
  navigateTo(page) {
    window.location.href = page + ".jsp";
  }

  // 이벤트 리스너 설정
  setupEventListeners() {
    // 폼 제출 이벤트
    const forms = document.querySelectorAll('form[id$="Form"]');
    forms.forEach((form) => {
      form.addEventListener("submit", (e) => {
        this.handleFormSubmit(e, form);
      });
    });

    // 삭제 버튼 이벤트
    const deleteButtons = document.querySelectorAll(".btn-delete");
    deleteButtons.forEach((button) => {
      button.addEventListener("click", (e) => {
        this.handleDeleteClick(e);
      });
    });
  }

  // 폼 제출 처리
  handleFormSubmit(event, form) {
    const formData = new FormData(form);
    const menuData = {
      name: formData.get("name"),
      spicy: formData.get("spicy"),
      price: parseInt(formData.get("price")),
    };

    // 로컬 스토리지에 임시 저장
    localStorage.setItem("tempMenu", JSON.stringify(menuData));
  }

  // 삭제 버튼 클릭 처리
  handleDeleteClick(event) {
    const button = event.target;
    const id = button.getAttribute("data-id");
    const name = button.getAttribute("data-name");

    if (id && name) {
      this.confirmDelete(id, name);
    }
  }

  // 삭제 확인
  confirmDelete(id, name) {
    if (confirm(`정말로 "${name}" 메뉴를 삭제하시겠습니까?`)) {
      this.deleteMenu(id)
        .then(() => {
          // 페이지 새로고침 또는 목록 업데이트
          window.location.reload();
        })
        .catch((error) => {
          alert("삭제 중 오류가 발생했습니다: " + error.message);
        });
    }
  }

  // 메뉴 목록 렌더링
  renderMenuList(menus, containerId) {
    const container = document.getElementById(containerId);
    if (!container) return;

    if (!menus || menus.length === 0) {
      container.innerHTML =
        '<div class="no-data"><p>등록된 메뉴가 없습니다.</p></div>';
      return;
    }

    const table = document.createElement("table");
    table.className = "menu-table";

    // 테이블 헤더
    const thead = document.createElement("thead");
    thead.innerHTML = `
            <tr>
                <th>메뉴 이름</th>
                <th>맵기</th>
                <th>가격</th>
                <th>작업</th>
            </tr>
        `;
    table.appendChild(thead);

    // 테이블 바디
    const tbody = document.createElement("tbody");
    menus.forEach((menu) => {
      const row = document.createElement("tr");
      const spicyClass = this.getSpicyClass(menu.spicy);
      row.innerHTML = `
                <td>${menu.name}</td>
                <td><span class="${spicyClass}">${menu.spicy}</span></td>
                <td>${menu.price.toLocaleString()}원</td>
                <td>
                    <button class="btn btn-edit" onclick="editMenu(${
                      menu.id
                    })">수정</button>
                    <button class="btn btn-delete" onclick="deleteMenu(${
                      menu.id
                    }, '${menu.name}')">삭제</button>
                </td>
            `;
      tbody.appendChild(row);
    });
    table.appendChild(tbody);

    container.innerHTML = "";
    container.appendChild(table);
  }

  // 맵기에 따른 CSS 클래스 반환
  getSpicyClass(spicy) {
    switch (spicy) {
      case "순한맛":
        return "spicy-mild";
      case "중간맛":
        return "spicy-medium";
      case "매운맛":
        return "spicy-hot";
      case "아주매운맛":
        return "spicy-very-hot";
      default:
        return "";
    }
  }
}

// 전역 함수들
function navigateTo(page) {
  window.location.href = page + ".jsp";
}

function editMenu(id) {
  window.location.href = "edit.jsp?id=" + id;
}

function deleteMenu(id, name) {
  if (confirm(`정말로 "${name}" 메뉴를 삭제하시겠습니까?`)) {
    const form = document.createElement("form");
    form.method = "POST";
    form.action = "/menu/delete";

    const idInput = document.createElement("input");
    idInput.type = "hidden";
    idInput.name = "id";
    idInput.value = id;

    form.appendChild(idInput);
    document.body.appendChild(form);
    form.submit();
  }
}

// 페이지 로드 시 메뉴 매니저 초기화
let menuManager;
window.addEventListener("load", function () {
  menuManager = new MenuManager();

  // 서버에서 최신 데이터 가져오기
  menuManager.fetchMenusFromServer();
});
