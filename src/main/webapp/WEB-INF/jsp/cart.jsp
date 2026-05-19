<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head>
    <title>My Cart | The Sweet Palette</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background: linear-gradient(135deg, #fff0f5 0%, #ffe4e8 100%); padding: 50px; min-height: 100vh; margin: 0; }
        .card { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); max-width: 1000px; margin: auto; }
        h2 { font-family: 'Playfair Display', serif; }
        table { width: 100%; border-collapse: collapse; margin-top: 30px; }
        th { text-align: left; padding: 15px; border-bottom: 2px solid #eee; }
        td { padding: 15px; border-bottom: 1px solid #eee; }
        .btn { padding: 10px 20px; border-radius: 50px; background: #ff85a2; color: white; text-decoration: none; border: none; font-weight: 600; cursor: pointer; }
        .btn-remove { background: #ff4757; }
        .checkout-box { margin-top: 30px; text-align: right; }
        .total { font-size: 24px; font-weight: 600; color: #ff85a2; margin-bottom: 20px; }
        .qty-input { width: 60px; padding: 5px; border-radius: 5px; border: 1px solid #ddd; text-align: center; }
        .btn-update { background: #2d3436; margin-right: 10px; }
    </style>
</head>
<body>
    <div class="card">
        <a href="/" style="color: #ff85a2; text-decoration: none;">← Back to Home</a>
        <h2>My Cart</h2>
        <c:if test="${empty cart}">
            <p>Your cart is empty.</p>
        </c:if>
        <c:if test="${not empty cart}">
            <table>
                <thead>
                    <tr>
                        <th>Item</th>
                        <th>Details</th>
                        <th>Unit Price</th>
                        <th>Quantity</th>
                        <th>Subtotal</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${cart}">
                        <tr>
                            <td>${item.name}</td>
                            <td>
                                <c:if test="${item.weight != null}">Weight: ${item.weight} kg<br></c:if>
                                <c:if test="${not empty item.frosting}">Frosting: ${item.frosting}<br></c:if>
                                <c:if test="${not empty item.toppings}">Toppings: ${item.toppings}</c:if>
                            </td>
                            <td>Rs. <fmt:formatNumber value="${item.price}" maxFractionDigits="2"/></td>
                            <td>
                                <form action="/cart/update" method="post" style="margin:0; display:inline-block;">
                                    <input type="hidden" name="cartItemId" value="${item.cartItemId}">
                                    <input type="number" name="quantity" class="qty-input" value="${item.quantity}" min="1">
                                    <button type="submit" class="btn btn-update" style="padding: 5px 10px; font-size: 12px;">Update</button>
                                </form>
                            </td>
                            <td><strong>Rs. <fmt:formatNumber value="${item.price * item.quantity}" maxFractionDigits="2"/></strong></td>
                            <td>
                                <form action="/cart/remove" method="post" style="margin:0; display:inline-block;">
                                    <input type="hidden" name="cartItemId" value="${item.cartItemId}">
                                    <button type="submit" class="btn btn-remove" style="padding: 5px 10px; font-size: 12px;">Remove</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <div class="checkout-box">
                <div class="total">Total: Rs. <fmt:formatNumber value="${total}" maxFractionDigits="2"/></div>
                <a href="/checkout" class="btn" style="font-size: 18px; padding: 15px 30px; display: inline-block;">Proceed to Checkout</a>
            </div>
        </c:if>
    </div>
</body>
</html>
