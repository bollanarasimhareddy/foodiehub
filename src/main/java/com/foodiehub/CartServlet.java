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
        HttpSession session = request.getSession();

        Map<String, Integer> cart =
            (Map<String, Integer>) session.getAttribute("cart");

        if (cart == null) {
            cart = new LinkedHashMap<>();
            session.setAttribute("cart", cart);
        }

        if ("clear".equals(request.getParameter("action"))) {
            cart.clear();
        } else if (item != null && MENU.containsKey(item)) {
            cart.put(item, cart.getOrDefault(item, 0) + 1);
        }

        response.sendRedirect(request.getContextPath() + "/cart.jsp");
    }
}
