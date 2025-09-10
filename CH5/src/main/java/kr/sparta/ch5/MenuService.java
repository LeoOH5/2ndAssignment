package kr.sparta.ch5;

import org.springframework.stereotype.Service;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

@Service
public class MenuService {
    private static final List<Menu> menuList = new ArrayList<>();
    private static final AtomicLong idGenerator = new AtomicLong(1);

    // 더미데이터
    static {
        menuList.add(new Menu(idGenerator.getAndIncrement(), "김치찌개", "중간맛", 8000));
        menuList.add(new Menu(idGenerator.getAndIncrement(), "마라탕", "아주매운맛", 11000));
        menuList.add(new Menu(idGenerator.getAndIncrement(), "비빔밥", "순한맛", 9000));
    }

    public Menu addMenu(String name, String spicy, int price) {
        Menu menu = new Menu(idGenerator.getAndIncrement(), name, spicy, price);
        menuList.add(menu);
        return menu;
    }

    public Menu updateMenu(Long id, String name, String spicy, int price) {
        for (Menu menu : menuList) {
            if (menu.getId().equals(id)) {
                menu.setName(name);
                menu.setSpicy(spicy);
                menu.setPrice(price);
                return menu;
            }
        }
        return null;
    }

    public boolean deleteMenu(Long id) {
        return menuList.removeIf(menu -> menu.getId().equals(id));
    }

    public Menu getMenuById(Long id) {
        return menuList.stream()
                .filter(menu -> menu.getId().equals(id))
                .findFirst()
                .orElse(null);
    }

    public List<Menu> getMenus() {
        return Collections.unmodifiableList(menuList);
    }

    public int getMenuCount() {
        return menuList.size();
    }
}
