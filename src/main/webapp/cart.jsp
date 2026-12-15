<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Map" %>
<%
    Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
    int total = 0;
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Your Cart | FoodieHub</title><link rel="stylesheet" href="style.css"></head>
<body>
<header><h1>FoodieHub</h1><nav><a href="index.jsp">Home</a><a href="cart.jsp">Your Cart</a></nav></header>
<main>
    <h2>Your cart</h2>
    <% if (cart == null || cart.isEmpty()) { %>
        <p>Your cart is empty. <a href="index.jsp">Browse the menu</a>.</p>
    <% } else { %>
        <div class="cart">
        <% for (Map.Entry<String, Integer> entry : cart.entrySet()) {
               int price = switch (entry.getKey()) {
                   case "Veg Burger" -> 120;
                   case "Paneer Wrap" -> 150;
                   case "Masala Dosa" -> 90;
                   case "Veg Biryani" -> 180;
                   default -> 0;
               };
               int subtotal = price * entry.getValue();
               total += subtotal;
        %>
            <p><strong><%= entry.getKey() %></strong> × <%= entry.getValue() %> <span>₹<%= subtotal %></span></p>
        <% } %>
        <hr><h3>Total <span>₹<%= total %></span></h3>
        <form action="checkout.jsp" method="get"><button>Proceed to checkout</button></form>
        </div>
    <% } %>
</main>
<footer>FoodieHub demo project</footer>
</body>
</html>
