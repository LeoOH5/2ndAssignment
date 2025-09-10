package kr.sparta.ch5;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class MenuController {

    @Autowired
    private MenuService menuService;

    @GetMapping("/")
    public String home() {
        return "index";
    }

    @GetMapping("/form")
    public String form(Model model) {
        List<Menu> menus = menuService.getMenus();
        model.addAttribute("menus", menus);
        return "form";
    }

    @GetMapping("/list")
    public String list(Model model) {
        List<Menu> menus = menuService.getMenus();
        model.addAttribute("menus", menus);
        return "list";
    }

    @GetMapping("/edit")
    public String edit(@RequestParam Long id, Model model) {
        Menu menu = menuService.getMenuById(id);
        if (menu == null) {
            return "redirect:/list";
        }
        model.addAttribute("menu", menu);
        return "edit";
    }

    @PostMapping("/menu")
    public String createMenu(@RequestParam String name,
                           @RequestParam String spicy,
                           @RequestParam int price,
                           Model model) {
        if (name == null || name.isBlank() || spicy == null) {
            model.addAttribute("error", "입력값이 올바르지 않습니다.");
            model.addAttribute("menus", menuService.getMenus());
            return "form";
        }

        try {
            menuService.addMenu(name.trim(), spicy.trim(), price);
        } catch (Exception e) {
            model.addAttribute("error", "가격은 숫자만 입력하세요.");
            model.addAttribute("menus", menuService.getMenus());
            return "form";
        }

        return "redirect:/list";
    }

    @PostMapping("/menu/update")
    public String updateMenu(@RequestParam Long id,
                           @RequestParam String name,
                           @RequestParam String spicy,
                           @RequestParam int price,
                           Model model) {
        // 간단한 유효성 검사
        if (name == null || name.isBlank() || spicy == null) {
            model.addAttribute("error", "입력값이 올바르지 않습니다.");
            model.addAttribute("menu", menuService.getMenuById(id));
            return "edit";
        }

        try {
            Menu updatedMenu = menuService.updateMenu(id, name.trim(), spicy.trim(), price);
            if (updatedMenu == null) {
                model.addAttribute("error", "메뉴를 찾을 수 없습니다.");
                model.addAttribute("menu", menuService.getMenuById(id));
                return "edit";
            }
        } catch (Exception e) {
            model.addAttribute("error", "가격은 숫자만 입력하세요.");
            model.addAttribute("menu", menuService.getMenuById(id));
            return "edit";
        }

        return "redirect:/list";
    }

    @PostMapping("/menu/delete")
    public String deleteMenu(@RequestParam Long id) {
        menuService.deleteMenu(id);
        return "redirect:/list";
    }

    // JSON API for JavaScript
    @GetMapping("/api/menus")
    @ResponseBody
    public List<Menu> getMenusApi() {
        return menuService.getMenus();
    }

    @PostMapping("/api/menus")
    @ResponseBody
    public Menu createMenuApi(@RequestBody Menu menu) {
        return menuService.addMenu(menu.getName(), menu.getSpicy(), menu.getPrice());
    }

    @PutMapping("/api/menus/{id}")
    @ResponseBody
    public Menu updateMenuApi(@PathVariable Long id, @RequestBody Menu menu) {
        return menuService.updateMenu(id, menu.getName(), menu.getSpicy(), menu.getPrice());
    }

    @DeleteMapping("/api/menus/{id}")
    @ResponseBody
    public boolean deleteMenuApi(@PathVariable Long id) {
        return menuService.deleteMenu(id);
    }
}
