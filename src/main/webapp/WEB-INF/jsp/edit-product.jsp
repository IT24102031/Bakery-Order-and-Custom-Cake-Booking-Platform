<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Edit Product | The Sweet Palette</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background: #f8f9fa; margin: 0; display: flex; }
        .sidebar { width: 280px; background: white; height: 100vh; padding: 40px 30px; box-shadow: 2px 0 10px rgba(0,0,0,0.05); position: sticky; top: 0; }
        .sidebar h2 { font-family: 'Playfair Display', serif; color: #ff85a2; margin-top: 0; }
        .main { flex: 1; padding: 50px; overflow-y: auto; }
        .card { background: white; padding: 40px; border-radius: 20px; box-shadow: 0 4px 20px rgba(0,0,0,0.06); max-width: 650px; }
        .card h3 { font-family: 'Playfair Display', serif; font-size: 24px; color: #2d3436; margin-top: 0; border-bottom: 2px solid #ffccd5; padding-bottom: 15px; }
        label { display: block; font-weight: 600; margin-top: 16px; margin-bottom: 4px; color: #555; font-size: 14px; }
        input, select, textarea {
            width: 100%;
            padding: 11px 14px;
            border: 1px solid #ddd;
            border-radius: 10px;
            font-family: 'Outfit', sans-serif;
            font-size: 15px;
            box-sizing: border-box;
            transition: border 0.2s;
            background: #fafafa;
        }
        input:focus, select:focus, textarea:focus { outline: none; border-color: #ff85a2; background: white; }
        textarea { resize: vertical; min-height: 80px; }
        .preview-img { width: 100%; max-height: 180px; object-fit: cover; border-radius: 10px; margin-top: 10px; display: none; }
        .btn { background: #ff85a2; color: white; padding: 12px 30px; border: none; border-radius: 50px; cursor: pointer; font-size: 15px; font-weight: 600; text-decoration: none; display: inline-block; transition: 0.3s; }
        .btn:hover { background: #ff5c8a; }
        .btn-cancel { background: #b2bec3; margin-left: 10px; }
        .btn-cancel:hover { background: #636e72; }
        .btn-sidebar { background: #ff85a2; color: white; padding: 10px 20px; border-radius: 50px; text-decoration: none; font-weight: 600; display: block; text-align: center; margin-bottom: 15px; transition: 0.3s; }
        .btn-sidebar:hover { background: #ff5c8a; }
        .info-box { background: #fff8fa; border-left: 4px solid #ff85a2; padding: 12px 16px; border-radius: 8px; margin-bottom: 20px; font-size: 14px; color: #636e72; }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2>Admin Panel</h2>
        <p style="color:#636e72; margin-bottom:25px;">Logged in as: <strong>${user.username}</strong></p>
        <a href="/admin" class="btn-sidebar">← Back to Dashboard</a>
        <a href="/" class="btn-sidebar" style="background:#636e72;">View Site</a>
    </div>
    <div class="main">
        <div class="card">
            <h3>✏️ Edit Product</h3>
            <div class="info-box">
                All fields are pre-filled with the current product details. Only change what you need to update, then click <strong>Save Changes</strong>.
            </div>
            <form action="/admin/update-product" method="post">
                <input type="hidden" name="id" value="${product.id}">

                <label>Product Type</label>
                <select name="type" id="productType" onchange="updateExtraField()">
                    <option value="CAKE"     <c:if test="${product.type == 'Cake'}">selected</c:if>>Standard Cake</option>
                    <option value="CUSTOM"   <c:if test="${product.type == 'CustomCake'}">selected</c:if>>Customizable Cake</option>
                    <option value="STANDARD" <c:if test="${product.type == 'StandardBakeryItem'}">selected</c:if>>Other Bakery Item</option>
                </select>

                <label>Item Name</label>
                <input type="text" name="name" value="${product.name}" required placeholder="e.g. Chocolate Fudge Cake">

                <label>Base Price (Rs.)</label>
                <input type="number" name="price" value="${product.basePrice}" required step="0.01" min="0" placeholder="e.g. 1500">

                <div id="extraFieldWrapper">
                    <label id="extraLabel">Cake Category / Flavor</label>
                    <select name="extra" id="extraSelect" required style="width:100%; padding:11px 14px; margin:4px 0; border:1px solid #ddd; border-radius:10px; font-family:'Outfit',sans-serif; font-size:15px; box-sizing:border-box; background:#fafafa;">
                    </select>
                </div>

                <script>
                    var cakeOptions = [
                        { value: 'Birthday Cake',   label: '🎂 Birthday Cake' },
                        { value: 'Cupcake',         label: '🧁 Cupcake' },
                        { value: 'Cookies',         label: '🍪 Cookies' },
                        { value: 'Cheesecake',      label: '🍰 Cheesecake' },
                        { value: 'Wedding Cake',    label: '💍 Wedding Cake' },
                        { value: 'Red Velvet',      label: '🎀 Red Velvet' },
                        { value: 'Chocolate Cake',  label: '🍫 Chocolate Cake' },
                        { value: 'Fruit Cake',      label: '🍓 Fruit Cake' },
                        { value: 'Brownie',         label: '🟫 Brownie' },
                        { value: 'Muffin',          label: '🫐 Muffin' }
                    ];
                    var customOptions = [
                        { value: 'Chocolate',       label: '🍫 Chocolate' },
                        { value: 'Vanilla',         label: '🍦 Vanilla' },
                        { value: 'Strawberry',      label: '🍓 Strawberry' },
                        { value: 'Lemon',           label: '🍋 Lemon' },
                        { value: 'Red Velvet',      label: '🎀 Red Velvet' },
                        { value: 'Caramel',         label: '🍮 Caramel' },
                        { value: 'Blueberry',       label: '🫐 Blueberry' }
                    ];
                    var standardOptions = [
                        { value: 'Bread',           label: '🍞 Bread' },
                        { value: 'Cookies',         label: '🍪 Cookies' },
                        { value: 'Pastry',          label: '🥐 Pastry' },
                        { value: 'Donut',           label: '🍩 Donut' },
                        { value: 'Beverage',        label: '☕ Beverage' },
                        { value: 'Sandwich',        label: '🥪 Sandwich' },
                        { value: 'Pie',             label: '🥧 Pie' }
                    ];

                    var currentExtra = '${extra}'; // pre-filled from server

                    function updateExtraField(preserveCurrent) {
                        var type = document.getElementById('productType').value;
                        var select = document.getElementById('extraSelect');
                        var label = document.getElementById('extraLabel');
                        var options;

                        if (type === 'CAKE') {
                            label.textContent = 'Cake Category';
                            options = cakeOptions;
                        } else if (type === 'CUSTOM') {
                            label.textContent = 'Cake Flavor';
                            options = customOptions;
                        } else {
                            label.textContent = 'Item Category';
                            options = standardOptions;
                        }

                        select.innerHTML = '';
                        var matched = false;
                        options.forEach(function(opt) {
                            var o = document.createElement('option');
                            o.value = opt.value;
                            o.textContent = opt.label;
                            // Pre-select the existing saved value
                            if (preserveCurrent && opt.value === currentExtra) {
                                o.selected = true;
                                matched = true;
                            }
                            select.appendChild(o);
                        });
                        // If the saved value isn't in the list, add it as custom option
                        if (preserveCurrent && !matched && currentExtra) {
                            var o = document.createElement('option');
                            o.value = currentExtra;
                            o.textContent = currentExtra;
                            o.selected = true;
                            select.insertBefore(o, select.firstChild);
                        }
                    }

                    // Initialize on page load with current saved value
                    updateExtraField(true);
                </script>

                <label>Description</label>
                <textarea name="description" placeholder="Short product description..." style="width:100%;padding:11px 14px;border:1px solid #ddd;border-radius:10px;resize:vertical;min-height:80px;font-family:'Outfit',sans-serif;font-size:15px;box-sizing:border-box;background:#fafafa;">${product.description}</textarea>

                <label>Available Quantity</label>
                <input type="number" name="availableQuantity" value="${product.availableQuantity}" min="0" placeholder="e.g. 20">

                <label>Image URL</label>
                <input type="text" name="imageUrl" id="imageUrlInput" value="${product.imageUrl}" placeholder="https://... or /images/cake.jpg"
                       oninput="previewImage(this.value)">
                <c:if test="${not empty product.imageUrl}">
                    <img id="imgPreview" class="preview-img" src="${product.imageUrl}" style="display:block;" alt="Product Preview">
                </c:if>
                <c:if test="${empty product.imageUrl}">
                    <img id="imgPreview" class="preview-img" src="" alt="Product Preview">
                </c:if>

                <div style="margin-top: 30px; display: flex; align-items: center;">
                    <button type="submit" class="btn">💾 Save Changes</button>
                    <a href="/admin" class="btn btn-cancel">Cancel</a>
                </div>
            </form>
        </div>
    </div>
    <script>
        function previewImage(url) {
            const img = document.getElementById('imgPreview');
            if (url && url.trim() !== '') {
                img.src = url;
                img.style.display = 'block';
                img.onerror = function() { img.style.display = 'none'; };
            } else {
                img.style.display = 'none';
            }
        }
    </script>
</body>
</html>

