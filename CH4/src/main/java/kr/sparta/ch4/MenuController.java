package kr.sparta.ch4;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

/*
 Controller ?
 사용자의 요청을 처음으로 받아서
 어떤 작업을 해야 할지 판단하고** 그 작업을 Service에게 시키는 역할을 해요.
 */
@Controller
public class MenuController {

    private final MenuService menuService;
    
    public MenuController(MenuService menuService) {
        this.menuService = menuService;
    }

    @GetMapping("/")
    public String home() {
        return "index";
    }

    @GetMapping("/menu")
    public String menu(@RequestParam(defaultValue = "home") String action, Model model) {
        switch (action) {
            case "form":
                model.addAttribute("menus", menuService.getMenus());
                return "form";
            case "list":
                model.addAttribute("menus", menuService.getMenus());
                return "list";
            case "home":
            default:
                return "index";
        }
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

        return "redirect:/menu?action=list";
    }
}