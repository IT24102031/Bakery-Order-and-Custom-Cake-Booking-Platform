<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head>
    <title>Admin Dashboard | The Sweet Palette</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background: #f8f9fa; margin: 0; display: flex; }
        .sidebar { width: 300px; background: white; height: 100vh; padding: 40px; box-shadow: 2px 0 10px rgba(0,0,0,0.05); }
        .main { flex: 1; padding: 50px; overflow-y: auto; }
        .card { background: white; padding: 30px; border-radius: 20px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); margin-bottom: 30px; }
        input, select { width: 100%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 8px; }
        .btn { background: #ff85a2; color: white; padding: 12px 25px; border: none; border-radius: 50px; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { text-align: left; padding: 12px; border-bottom: 1px solid #eee; }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2>Admin Panel</h2>
        <p>Logged in as: ${user.username}</p>
        <a href="/" class="btn" style="text-decoration: none; display: inline-block;">Go to Site</a>
        <a href="/logout" style="display: block; margin-top: 20px; color: #ff85a2;">Logout</a>
    </div>
    <div class="main">
        <%-- Summary Stats Row --%>
        <div style="display:flex; gap:20px; margin-bottom:30px; flex-wrap:wrap;">
            <div class="card" style="flex:1; min-width:200px; padding:20px; text-align:center;">
                <div style="font-size:13px; color:#999; text-transform:uppercase; letter-spacing:1px;">Total Products</div>
                <div style="font-size:36px; font-weight:700; color:#ff85a2; margin-top:8px;">${products.size()}</div>
            </div>
            <div class="card" style="flex:1; min-width:200px; padding:20px; text-align:center;">
                <div style="font-size:13px; color:#999; text-transform:uppercase; letter-spacing:1px;">Total Orders</div>
                <div style="font-size:36px; font-weight:700; color:#ff85a2; margin-top:8px;">${orders.size()}</div>
            </div>
            <div class="card" style="flex:1; min-width:200px; padding:20px; text-align:center;">
                <div style="font-size:13px; color:#999; text-transform:uppercase; letter-spacing:1px;">Total Revenue</div>
                <c:set var="totalRevenue" value="0"/>
                <c:forEach var="order" items="${orders}">
                    <c:if test="${order.status != 'CANCELLED'}">
                        <c:set var="totalRevenue" value="${totalRevenue + order.totalPrice}"/>
                    </c:if>
                </c:forEach>
                <div style="font-size:28px; font-weight:700; color:#ff85a2; margin-top:8px;">Rs. <fmt:formatNumber value="${totalRevenue}" maxFractionDigits="2"/></div>
                <div style="font-size:11px; color:#bbb; margin-top:4px;">(excluding cancelled)</div>
            </div>
            <div class="card" style="flex:1; min-width:200px; padding:20px; text-align:center;">
                <div style="font-size:13px; color:#999; text-transform:uppercase; letter-spacing:1px;">Pending Orders</div>
                <c:set var="pendingCount" value="0"/>
                <c:forEach var="order" items="${orders}">
                    <c:if test="${order.status == 'PENDING'}">
                        <c:set var="pendingCount" value="${pendingCount + 1}"/>
                    </c:if>
                </c:forEach>
                <div style="font-size:36px; font-weight:700; color:#fdcb6e; margin-top:8px;">${pendingCount}</div>
            </div>
        </div>
        <div class="card">
            <h3>Add New Product</h3>
            <form action="/admin/add-product" method="post">
                <label>Product Type</label>
                <select name="type" id="productType" onchange="updateExtraField()">
                    <option value="CAKE">Standard Cake</option>
                    <option value="CUSTOM">Customizable Cake</option>
                    <option value="STANDARD">Other Bakery Item</option>
                </select>
                <label>Item Name</label>
                <input type="text" name="name" placeholder="Product Name" required>
                <label>Base Price (Rs.)</label>
                <input type="number" name="price" placeholder="Base Price" step="0.01" min="0" required>

                <%-- Dynamic extra field: changes based on product type --%>
                <div id="extraFieldWrapper">
                    <label id="extraLabel">Cake Category</label>
                    <select name="extra" id="extraSelect" required style="width:100%; padding:10px; margin:10px 0; border:1px solid #ddd; border-radius:8px;">
                        <option value="Birthday Cake">🎂 Birthday Cake</option>
                        <option value="Cupcake">🧁 Cupcake</option>
                        <option value="Cookies">🍪 Cookies</option>
                        <option value="Cheesecake">🍰 Cheesecake</option>
                        <option value="Wedding Cake">💍 Wedding Cake</option>
                        <option value="Red Velvet">🎀 Red Velvet</option>
                        <option value="Chocolate Cake">🍫 Chocolate Cake</option>
                        <option value="Fruit Cake">🍓 Fruit Cake</option>
                        <option value="Brownie">🟫 Brownie</option>
                        <option value="Muffin">🫐 Muffin</option>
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
                        { value: 'Doughnut',          label:'🍩 Doughnut' }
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

                    function updateExtraField() {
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
                        options.forEach(function(opt) {
                            var o = document.createElement('option');
                            o.value = opt.value;
                            o.textContent = opt.label;
                            select.appendChild(o);
                        });
                    }
                </script>
                <label>Description</label>
                <textarea name="description" placeholder="Short product description..." style="width:100%;padding:10px;border:1px solid #ddd;border-radius:8px;resize:vertical;min-height:70px;font-family:'Outfit',sans-serif;"></textarea>
                <label>Available Quantity</label>
                <input type="number" name="availableQuantity" placeholder="e.g. 20" min="0" value="0">
                <label>Image URL</label>
                <input type="text" name="imageUrl" placeholder="Image URL (e.g. /images/cake.png)">
                <button type="submit" class="btn" style="margin-top:10px;">Add Item</button>
            </form>
        </div>

        <div class="card">
            <h3>All Products</h3>
            <table>
                <tr><th>ID</th><th>Name</th><th>Type</th><th>Base Price</th><th>Calc. Price</th><th>Qty</th><th>Description</th><th>Actions</th></tr>
                <c:forEach var="item" items="${products}">
                    <tr>
                        <td>${item.id}</td>
                        <td>${item.name}</td>
                        <td>${item.type}</td>
                        <td>Rs. <fmt:formatNumber value="${item.basePrice}" maxFractionDigits="2"/></td>
                        <td>Rs. <fmt:formatNumber value="${item.calculatePrice()}" maxFractionDigits="2"/></td>
                        <td>${item.availableQuantity}</td>
                        <td style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;" title="${item.description}">${item.description}</td>
                        <td>
                            <a href="/admin/edit-product/${item.id}" class="btn" style="padding: 5px 10px; font-size: 12px; margin-right: 5px;">Edit</a>
                            <a href="/admin/delete-product/${item.id}" class="btn" style="padding: 5px 10px; font-size: 12px; background: #ff4757;" onclick="return confirm('Are you sure you want to delete this product?');">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>

        <div class="card">
            <h3>All Orders</h3>
            <table>
                <tr><th>ID</th><th>Customer</th><th>Item</th><th>Total Price</th><th>Status</th><th>Actions</th></tr>
                <c:forEach var="order" items="${orders}">
                    <tr>
                        <td>#${order.orderId}</td>
                        <td>${order.customerUsername}</td>
                        <td>${order.itemId}</td>
                        <td><strong>Rs. <fmt:formatNumber value="${order.totalPrice}" maxFractionDigits="2"/></strong></td>
                        <td>
                            <form action="/admin/update-order-status" method="post" style="display:inline; margin: 0;">
                                <input type="hidden" name="orderId" value="${order.orderId}">
                                <select name="status" style="width: auto; padding: 5px; margin: 0;">
                                    <option value="PENDING" ${order.status == 'PENDING' ? 'selected' : ''}>PENDING</option>
                                    <option value="READY" ${order.status == 'READY' ? 'selected' : ''}>READY</option>
                                    <option value="COMPLETED" ${order.status == 'COMPLETED' ? 'selected' : ''}>COMPLETED</option>
                                    <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>CANCELLED</option>
                                </select>
                                <button type="submit" class="btn" style="padding: 5px 10px; font-size: 12px; margin-left: 5px;">Update</button>
                            </form>
                        </td>
                        <td>
                            <a href="/admin/delete-order/${order.orderId}" class="btn" style="padding: 5px 10px; font-size: 12px; background: #ff4757;" onclick="return confirm('Are you sure you want to cancel/delete this order?');">Cancel</a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </div>
</body>
</html>
