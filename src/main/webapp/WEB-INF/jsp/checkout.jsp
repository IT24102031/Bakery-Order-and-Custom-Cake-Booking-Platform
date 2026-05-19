<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head>
    <title>Checkout | The Sweet Palette</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background: linear-gradient(135deg, #fff0f5 0%, #ffe4e8 100%); margin: 0; min-height: 100vh; padding: 40px; }
        .container { max-width: 800px; margin: auto; background: white; padding: 40px; border-radius: 20px; box-shadow: 0 10px 40px rgba(0,0,0,0.05); }
        h2 { font-family: 'Playfair Display', serif; text-align: center; color: #ff85a2; font-size: 32px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 600; color: #2d3436; }
        input[type="text"], input[type="tel"], textarea, select { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 10px; outline: none; box-sizing: border-box; font-family: 'Outfit', sans-serif; }
        .btn { display: block; width: 100%; text-align: center; background: #ff85a2; color: white; padding: 15px; border: none; border-radius: 50px; font-weight: 600; cursor: pointer; transition: 0.3s; font-size: 18px; margin-top: 30px; }
        .btn:hover { background: #ff5c8a; }
        .order-summary { background: #fdf5f6; padding: 20px; border-radius: 15px; margin-bottom: 30px; }
        .order-summary h3 { margin-top: 0; color: #2d3436; }
        .total-price { font-size: 24px; font-weight: 600; color: #ff85a2; margin-top: 15px; border-top: 2px dashed #ffccd5; padding-top: 15px; }
        .back-link { display: inline-block; margin-bottom: 20px; color: #ff85a2; text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <div class="container">
        <a href="/cart" class="back-link">← Back to Cart</a>
        <h2>Checkout</h2>
        
        <div class="order-summary">
            <h3>Order Summary</h3>
            <ul>
                <c:forEach var="item" items="${cart}">
                    <li>${item.quantity}x ${item.name} — Rs. <fmt:formatNumber value="${item.price}" maxFractionDigits="2"/> each = <strong>Rs. <fmt:formatNumber value="${item.price * item.quantity}" maxFractionDigits="2"/></strong></li>
                </c:forEach>
            </ul>
            <div class="total-price">Total Amount: Rs. <fmt:formatNumber value="${total}" maxFractionDigits="2"/></div>
        </div>

        <form action="/place-order" method="post">
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="customerName" required placeholder="John Doe">
            </div>
            
            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phoneNumber" required placeholder="+1234567890">
            </div>
            
            <div class="form-group">
                <label>Delivery Address</label>
                <textarea name="address" rows="3" required placeholder="123 Bakery Street..."></textarea>
            </div>
            
            <div class="form-group">
                <label>Payment Method</label>
                <select name="paymentMethod" required>
                    <option value="Cash on Delivery">Cash on Delivery (COD)</option>
                    <option value="Credit Card">Credit Card</option>
                    <option value="Debit Card">Debit Card</option>
                </select>
            </div>
            
            <button type="submit" class="btn">Place Order</button>
        </form>
    </div>
</body>
</html>
