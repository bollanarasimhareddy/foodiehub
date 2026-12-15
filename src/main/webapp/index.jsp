<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>FoodieHub | Home</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<header><h1>FoodieHub</h1><nav><a href="index.jsp">Home</a><a href="cart.jsp">Your Cart</a></nav></header>
<main>
    <section class="hero">
        <p class="eyebrow">GOOD FOOD, GOOD MOOD</p>
        <h2>What would you like to eat today?</h2>
        <p>Explore simple, tasty favourites from FoodieHub.</p>
    </section>
    <h2>Popular menu</h2>
    <section class="menu">
        <article class="food"><div class="emoji">🍔</div><h3>Veg Burger</h3><p>₹120</p><form action="cart" method="post"><input type="hidden" name="item" value="Veg Burger"><button>Add to cart</button></form></article>
        <article class="food"><div class="emoji">🌯</div><h3>Paneer Wrap</h3><p>₹150</p><form action="cart" method="post"><input type="hidden" name="item" value="Paneer Wrap"><button>Add to cart</button></form></article>
        <article class="food"><div class="emoji">🥞</div><h3>Masala Dosa</h3><p>₹90</p><form action="cart" method="post"><input type="hidden" name="item" value="Masala Dosa"><button>Add to cart</button></form></article>
        <article class="food"><div class="emoji">🍛</div><h3>Veg Biryani</h3><p>₹180</p><form action="cart" method="post"><input type="hidden" name="item" value="Veg Biryani"><button>Add to cart</button></form></article>
    </section>
</main>
<footer>FoodieHub demo project · Built with Java, JSP and Maven</footer>
</body>
</html>
