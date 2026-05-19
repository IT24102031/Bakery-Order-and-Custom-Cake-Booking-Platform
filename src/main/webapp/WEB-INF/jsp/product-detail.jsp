<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>${product.name} | The Sweet Palette</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background: linear-gradient(135deg, #fff0f5 0%, #ffe4e8 100%); margin: 0; min-height: 100vh; }
        .container { max-width: 900px; margin: 100px auto; background: white; border-radius: 30px; display: flex; overflow: hidden; box-shadow: 0 10px 40px rgba(0,0,0,0.05); }
        .details { padding: 50px; flex: 1; }
        h1 { font-family: 'Playfair Display', serif; font-size: 42px; margin: 0; }
        .price { color: #ff85a2; font-size: 32px; font-weight: 600; margin: 20px 0; }
        .form-group { margin-bottom: 25px; }
        label { display: block; margin-bottom: 10px; font-weight: 600; }
        select, input { width: 100%; padding: 12px; border: 1px solid #eee; border-radius: 10px; outline: none; }
        .btn { display: block; text-align: center; background: #ff85a2; color: white; padding: 15px; border: none; border-radius: 50px; font-weight: 600; cursor: pointer; transition: 0.3s; text-decoration: none; }
        .btn:hover { background: #ff5c8a; }
    </style>
</head>
<body>
    <div class="container">
        <div class="details">
            <c:if test="${not empty product.imageUrl}">
                <img src="${product.imageUrl}" style="width: 100%; height: 300px; object-fit: cover; border-radius: 15px; margin-bottom: 20px;" alt="${product.name}">
            </c:if>
            <h1>${product.name}</h1>
            <p style="color:#636e72;">Category: <strong>${product.type}</strong></p>
            <c:if test="${not empty product.description}">
                <p style="color:#555; line-height:1.6; margin: 10px 0;">${product.description}</p>
            </c:if>
            <div class="price">Base Price: Rs. ${product.basePrice}</div>
            <c:if test="${product.availableQuantity > 0}">
                <p style="color:#00b894; font-weight:600;">✔ In Stock: ${product.availableQuantity} available</p>
            </c:if>
            <c:if test="${product.availableQuantity == 0}">
                <p style="color:#ff7675; font-weight:600;">⚠ Stock not specified</p>
            </c:if>
            
            <form action="/cart/add" method="post">
                <input type="hidden" name="productId" value="${product.id}">
                
                <c:if test="${product.type == 'CustomCake'}">
                    <div class="form-group">
                        <label>Weight (kg)</label>
                        <input type="number" name="weight" step="0.5" value="1.0" min="1" required>
                    </div>
                    <div class="form-group">
                        <label>Frosting</label>
                        <select name="frosting">
                            <option value="Vanilla">Vanilla Buttercream</option>
                            <option value="Chocolate">Chocolate Ganache</option>
                            <option value="CreamCheese">Cream Cheese</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Toppings</label>
                        <select name="toppings">
                            <option value="Sprinkles">Sprinkles</option>
                            <option value="Fruit">Fresh Fruits</option>
                            <option value="Nuts">Roasted Nuts</option>
                        </select>
                    </div>
                </c:if>
                
                <button type="submit" class="btn">Add to Cart</button>
            </form>
        </div>
    </div>
</body>
</html>
