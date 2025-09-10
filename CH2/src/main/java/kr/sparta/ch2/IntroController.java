package kr.sparta.ch2;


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


    private final MbtiEmojiService mbtiEmojiService;

    public IntroController(MbtiEmojiService mbtiEmojiService) {
        this.mbtiEmojiService = mbtiEmojiService;
    }

    @GetMapping("/profile")
    public String redirectToForm() {
        return "redirect:/profile/new";
    }

    @GetMapping("/profile/new")
    public String showForm(Model model) {
        model.addAttribute("form", new Person());
        return "form";
    }


    @PostMapping("/profile")
    public String submit(@ModelAttribute("form") Person form, Model model) {
        String emoji = mbtiEmojiService.getEmoji(form.getMbti());
        model.addAttribute("emoji", emoji);
        return "result";
    }
}
