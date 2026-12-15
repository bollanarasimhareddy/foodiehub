package com.foodiehub;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final Map<String, Integer> MENU = Map.of(
            "Veg Burger", 120,
            "Paneer Wrap", 150,
            "Masala Dosa", 90,
            "Veg Biryani", 180
    );

    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String item = request.getParameter("item");
        if (item != null && MENU.containsKey(item)) {
            HttpSession session = request.getSession();
            Map<String, Integer> cart =
                    (Map<String, Integer>) session.getAttribute("cart");
            if (cart == null) {
                cart = new LinkedHashMap<>();
            }
            cart.merge(item, 1, Integer::sum);
            session.setAttribute("cart", cart);
        }
        response.sendRedirect(request.getContextPath() + "/cart.jsp");
    }
}
