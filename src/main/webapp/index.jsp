<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>FoodieHub - Home</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<header>
    <h1>FoodieHub</h1>
    <nav><a href="index.jsp">Home</a><a href="cart.jsp">View Cart</a></nav>
</header>
<main>
    <h2>Fresh food, simple ordering</h2>
    <p>Choose an item and add it to your cart.</p>
    <section class="menu">
        <article><h3>Veg Burger</h3><p>₹120</p><form action="cart" method="post"><input type="hidden" name="item" value="Veg Burger"><button>Add to cart</button></form></article>
        <article><h3>Paneer Wrap</h3><p>₹150</p><form action="cart" method="post"><input type="hidden" name="item" value="Paneer Wrap"><button>Add to cart</button></form></article>
        <article><h3>Masala Dosa</h3><p>₹90</p><form action="cart" method="post"><input type="hidden" name="item" value="Masala Dosa"><button>Add to cart</button></form></article>
        <article><h3>Veg Biryani</h3><p>₹180</p><form action="cart" method="post"><input type="hidden" name="item" value="Veg Biryani"><button>Add to cart</button></form></article>
    </section>
</main>
</body>
</html>
