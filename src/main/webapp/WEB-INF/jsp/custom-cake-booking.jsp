<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Book a Custom Cake | The Sweet Palette</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background: linear-gradient(135deg, #fff0f5 0%, #ffe4e8 100%); margin: 0; min-height: 100vh; }
        .container { max-width: 800px; margin: 50px auto; background: white; padding: 40px; border-radius: 20px; box-shadow: 0 10px 40px rgba(0,0,0,0.05); }
        h2 { font-family: 'Playfair Display', serif; text-align: center; color: #ff85a2; font-size: 32px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: 600; color: #2d3436; }
        input[type="text"], input[type="date"], select, textarea, input[type="file"] { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 10px; outline: none; box-sizing: border-box; font-family: 'Outfit', sans-serif; }
        .btn { display: block; width: 100%; text-align: center; background: #ff85a2; color: white; padding: 15px; border: none; border-radius: 50px; font-weight: 600; cursor: pointer; transition: 0.3s; font-size: 16px; margin-top: 20px; }
        .btn:hover { background: #ff5c8a; }
        .alert { padding: 15px; background: #d4edda; color: #155724; border-radius: 10px; margin-bottom: 20px; text-align: center; font-weight: 600; }
        .back-link { display: inline-block; margin-bottom: 20px; color: #ff85a2; text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <div class="container">
        <a href="/" class="back-link">← Back to Home</a>
        <h2>Book a Custom Cake</h2>
        
        <c:if test="${not empty successMessage}">
            <div class="alert">${successMessage}</div>
        </c:if>

        <form action="/custom-cake-booking" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label>Cake Type</label>
                <select name="cakeType" required>
                    <option value="Wedding Cake">Wedding Cake</option>
                    <option value="Birthday Cake">Birthday Cake</option>
                    <option value="Anniversary Cake">Anniversary Cake</option>
                    <option value="Themed Cake">Themed Cake</option>
                    <option value="Other">Other</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Cake Size (e.g. 1kg, 2 Tier, etc.)</label>
                <input type="text" name="cakeSize" placeholder="Enter size or weight" required>
            </div>
            
            <div class="form-group">
                <label>Flavor</label>
                <select name="flavor" required>
                    <option value="Chocolate Truffle">Chocolate Truffle</option>
                    <option value="Vanilla Bean">Vanilla Bean</option>
                    <option value="Red Velvet">Red Velvet</option>
                    <option value="Black Forest">Black Forest</option>
                    <option value="Strawberry">Strawberry</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Custom Message on Cake</label>
                <input type="text" name="customMessage" placeholder="e.g. Happy Birthday John!">
            </div>
            
            <div class="form-group">
                <label>Delivery Date</label>
                <input type="date" name="deliveryDate" required>
            </div>
            
            <div class="form-group">
                <label>Upload Reference Image</label>
                <!-- Note: The server handles file uploads as part of standard multi-part request -->
                <input type="file" name="referenceImageFile" accept="image/*">
            </div>
            
            <div class="form-group">
                <label>Special Instructions</label>
                <textarea name="specialInstructions" rows="4" placeholder="Any specific design requests or dietary requirements?"></textarea>
            </div>
            
            <button type="submit" class="btn">Submit Booking</button>
        </form>
    </div>
</body>
</html>
