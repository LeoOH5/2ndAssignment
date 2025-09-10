package kr.sparta.ch3;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

/*
 Controller ?
 사용자의 요청을 처음으로 받아서
 어떤 작업을 해야 할지 판단하고** 그 작업을 Service에게 시키는 역할을 해요.
 */
@Controller
public class IntroController {

    @GetMapping("/profile")
    public String redirectToForm() {
        return "redirect:/profile/new";
    }

    @GetMapping("/profile/new")
    public String showForm(Model model) {
        model.addAttribute("form", new Person());
        return "form"; // templates/form.html
    }

    @PostMapping("/profile")
    public String submit(@ModelAttribute("form") Person form, Model model) {
        model.addAttribute("name", form.getName());
        model.addAttribute("age", form.getAge());
        model.addAttribute("mbti", form.getMbti());

        String foodsString = form.getFoods();
        if (foodsString != null && !foodsString.trim().isEmpty()) {
            String[] foodsArray = foodsString.split(",");
            for (int i = 0; i < foodsArray.length; i++) {
                foodsArray[i] = foodsArray[i].trim();
            }
            model.addAttribute("foods", foodsArray);
        } else {
            model.addAttribute("foods", new String[0]);
        }
        
        return "result";
    }

}
