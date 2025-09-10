package kr.sparta.ch3;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.RequestDispatcher;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "IntroServlet", urlPatterns = {"/intro"})
public class IntroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding(StandardCharsets.UTF_8.name());

        String name = request.getParameter("name");
        String age = request.getParameter("age");
        String mbti = request.getParameter("mbti");
        String foodsRaw = request.getParameter("foods");

        List<String> foodsList = new ArrayList<>();
        if (foodsRaw != null) {
            String[] parts = foodsRaw.split(",");
            for (String p : parts) {
                String item = p.trim();
                if (!item.isEmpty()) {
                    foodsList.add(item);
                }
            }
        }
        String[] foods = foodsList.toArray(new String[0]);

        request.setAttribute("name", name);
        request.setAttribute("age", age);
        request.setAttribute("mbti", mbti);
        request.setAttribute("foods", foods);

        RequestDispatcher rd = request.getRequestDispatcher("/result.jsp");
        rd.forward(request, response);
    }
}

