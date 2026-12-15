<%@ page contentType="text/html;charset=UTF-8" %>
<%
    session.removeAttribute("cart");
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Order confirmed | FoodieHub</title><link rel="stylesheet" href="style.css"></head>
<body>
<header><h1>FoodieHub</h1><nav><a href="index.jsp">Home</a></nav></header>
<main class="confirmation"><div class="emoji">✅</div><h2>Thank you!</h2><p>Your demo order has been placed successfully.</p><a class="button-link" href="index.jsp">Back to menu</a></main>
<footer>FoodieHub demo project · No real payment is collected</footer>
</body>
</html>
