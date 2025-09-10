package kr.sparta.ch4;

import org.springframework.stereotype.Service;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Service
public class MenuService {
    private static final List<Menu> menuList = new ArrayList<>();

    static {
        menuList.add(new Menu("김치찌개", "중간맛", 8000));
        menuList.add(new Menu("마라탕", "아주매운맛", 11000));
        menuList.add(new Menu("비빔밥", "순한맛", 9000));
    }

    public void addMenu(String name, String spicy, int price) {
        menuList.add(new Menu(name, spicy, price));
    }

    public List<Menu> getMenus() {
        return Collections.unmodifiableList(menuList);
    }
}
