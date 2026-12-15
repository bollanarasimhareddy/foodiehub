<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html>
<head><title>Your Cart - FoodieHub</title><link rel="stylesheet" href="style.css"></head>
<body>
<header><h1>FoodieHub</h1><nav><a href="index.jsp">Home</a><a href="cart.jsp">View Cart</a></nav></header>
<main>
<h2>Your cart</h2>
<%
    Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
    int total = 0;
    if (cart == null || cart.isEmpty()) {
%>
    <p>Your cart is empty. <a href="index.jsp">Browse the menu</a>.</p>
<%
    } else {
%>
<table><tr><th>Item</th><th>Quantity</th><th>Price</th><th>Subtotal</th></tr>
<%
        for (Map.Entry<String, Integer> entry : cart.entrySet()) {
            int price = entry.getKey().equals("Veg Burger") ? 120 :
                        entry.getKey().equals("Paneer Wrap") ? 150 :
                        entry.getKey().equals("Masala Dosa") ? 90 : 180;
            int subtotal = price * entry.getValue();
            total += subtotal;
%>
<tr><td><%= entry.getKey() %></td><td><%= entry.getValue() %></td><td>₹<%= price %></td><td>₹<%= subtotal %></td></tr>
<%      } %>
</table>
<h3>Total: ₹<%= total %></h3>
<form action="checkout.jsp" method="get"><button>Proceed to checkout</button></form>
<form action="cart" method="post"><input type="hidden" name="action" value="clear"><button class="secondary">Clear cart</button></form>
<% } %>
</main>
</body>
</html>
