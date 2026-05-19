<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <html>

        <head>
            <title>The Sweet Palette | Bakery & Custom Cakes</title>
            <link
                href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&family=Playfair+Display:wght@700&display=swap"
                rel="stylesheet">
            <style>
                :root {
                    --primary: #ff85a2;
                    --secondary: #ffccd5;
                    --dark: #2d3436;
                    --light: linear-gradient(135deg, #fff0f5 0%, #ffe4e8 100%);
                    --glass: rgba(255, 255, 255, 0.8);
                }

                body {
                    font-family: 'Outfit', sans-serif;
                    background: var(--light);
                    color: var(--dark);
                    margin: 0;
                    padding: 0;
                }

                nav {
                    background: var(--glass);
                    backdrop-filter: blur(10px);
                    padding: 20px 50px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    position: sticky;
                    top: 0;
                    z-index: 100;
                    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
                }

                .logo {
                    font-family: 'Playfair Display', serif;
                    font-size: 24px;
                    color: var(--primary);
                    text-decoration: none;
                }

                .hero {
                    height: 60vh;
                    background: linear-gradient(135deg, #ff85a2 0%, #ffccd5 100%);
                    display: flex;
                    flex-direction: column;
                    justify-content: center;
                    align-items: center;
                    color: white;
                    text-align: center;
                }

                .hero h1 {
                    font-family: 'Playfair Display', serif;
                    font-size: 64px;
                    margin-bottom: 10px;
                }

                .container {
                    max-width: 1200px;
                    margin: 50px auto;
                    padding: 0 20px;
                }

                .catalog {
                    display: grid;
                    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
                    gap: 30px;
                }

                .product-card {
                    background: white;
                    border-radius: 20px;
                    overflow: hidden;
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
                    transition: transform 0.3s ease;
                    text-decoration: none;
                    color: inherit;
                }

                .product-card:hover {
                    transform: translateY(-10px);
                }

                .product-info {
                    padding: 25px;
                }

                .product-info h3 {
                    margin: 0 0 10px 0;
                    font-family: 'Playfair Display', serif;
                }

                .price {
                    color: var(--primary);
                    font-weight: 600;
                    font-size: 20px;
                }

                .btn {
                    padding: 10px 25px;
                    border-radius: 50px;
                    text-decoration: none;
                    font-weight: 600;
                    transition: 0.3s;
                }

                .btn-primary {
                    background: var(--primary);
                    color: white;
                }

                .btn-primary:hover {
                    background: #ff5c8a;
                }

                .filters {
                    display: flex;
                    justify-content: center;
                    gap: 15px;
                    margin: 30px 0;
                    flex-wrap: wrap;
                }

                .filter-btn {
                    padding: 8px 20px;
                    border-radius: 20px;
                    border: 1px solid var(--primary);
                    background: transparent;
                    color: var(--primary);
                    cursor: pointer;
                    transition: 0.3s;
                    font-family: 'Outfit', sans-serif;
                    font-weight: 600;
                    text-decoration: none;
                }

                .filter-btn:hover,
                .filter-btn.active {
                    background: var(--primary);
                    color: white;
                }

                .search-bar {
                    display: flex;
                    justify-content: center;
                    margin-bottom: 20px;
                }

                .search-input {
                    width: 300px;
                    padding: 10px 15px;
                    border-radius: 50px 0 0 50px;
                    border: 1px solid #ddd;
                    outline: none;
                    font-family: 'Outfit', sans-serif;
                }

                .search-btn {
                    padding: 10px 20px;
                    border-radius: 0 50px 50px 0;
                    border: none;
                    background: var(--dark);
                    color: white;
                    cursor: pointer;
                    font-weight: 600;
                }
            </style>
        </head>

        <body>
            <nav>
                <a href="/" class="logo">The Sweet Palette</a>
                <div>
                    <c:choose>
                        <c:when test="${user != null}">
                            <span>Welcome, ${user.username}!</span>
                            <c:if test="${user.role == 'ADMIN'}"><a href="/admin" class="btn">Admin</a></c:if>
                            <a href="/cart" class="btn">My Cart</a>
                            <a href="/my-orders" class="btn">My Orders</a>
                            <a href="/logout" class="btn">Logout</a>
                        </c:when>
                        <c:otherwise>
                            <a href="/login" class="btn">Login</a>
                            <a href="/register" class="btn btn-primary">Register</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </nav>

            <div class="hero">
                <h1>Handcrafted Happiness</h1>
                <p>Baking memories, one cake at a time.</p>
            </div>

            <div class="container">
                <h2 style="text-align: center; font-family: 'Playfair Display', serif; font-size: 36px;">Our Creations
                </h2>

                <form action="/" method="get" class="search-bar">
                    <input type="text" name="search" class="search-input" placeholder="Search products..."
                        value="${param.search}">
                    <button type="submit" class="search-btn">Search</button>
                </form>

                <div class="filters">
                    <a href="/" class="filter-btn ${empty param.category ? 'active' : ''}">All</a>
                    <a href="/?category=Cake" class="filter-btn ${param.category == 'Cake' ? 'active' : ''}">Cakes</a>
                    <a href="/?category=Cupcake"
                        class="filter-btn ${param.category == 'Cupcake' ? 'active' : ''}">Cupcakes</a>
                    <a href="/?category=Donut"
                        class="filter-btn ${param.category == 'Donut' ? 'active' : ''}">Donuts</a>
                    <a href="/?category=Pastry"
                        class="filter-btn ${param.category == 'Pastry' ? 'active' : ''}">Pastries</a>
                    <a href="/?category=Cookie"
                        class="filter-btn ${param.category == 'Cookie' ? 'active' : ''}">Cookies</a>
                    <a href="/?category=Beverage"
                        class="filter-btn ${param.category == 'Beverage' ? 'active' : ''}">Beverages</a>
                    <a href="/?category=Bread"
                        class="filter-btn ${param.category == 'Bread' ? 'active' : ''}">Breads</a>
                    <a href="/?category=custom"
                        class="filter-btn ${param.category == 'custom' ? 'active' : ''}">Custom Cakes</a>
                </div>

                <div class="catalog">
                    <c:forEach var="item" items="${products}">
                        <a href="/product/${item.id}" class="product-card">
                            <c:if test="${not empty item.imageUrl}">
                                <img src="${item.imageUrl}" style="width: 100%; height: 200px; object-fit: cover;"
                                    alt="${item.name}">
                            </c:if>
                            <div class="product-info">
                                <h3>${item.name}</h3>
                                <p style="color:#ff85a2; font-size:13px; font-weight:600; text-transform:uppercase; letter-spacing:1px; margin:0 0 8px;">${item.type}</p>
                                <div class="price">Rs. ${item.basePrice}</div>
                            </div>
                        </a>
                    </c:forEach>
                </div>
            </div>
        </body>

        </html>