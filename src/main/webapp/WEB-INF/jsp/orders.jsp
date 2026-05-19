<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<html>
<head>
    <title>My Orders | The Sweet Palette</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Outfit', sans-serif; background: linear-gradient(135deg, #fff0f5 0%, #ffe4e8 100%); padding: 50px; min-height: 100vh; margin: 0; }
        .card { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); max-width: 1100px; margin: auto; }
        h2 { font-family: 'Playfair Display', serif; color: #2d3436; margin-top: 0; font-size: 32px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th { text-align: left; padding: 15px; border-bottom: 2px solid #eee; color: #636e72; font-size: 13px; text-transform: uppercase; letter-spacing: 0.5px; }
        td { padding: 15px; border-bottom: 1px solid #f5f5f5; vertical-align: middle; }
        tr:hover td { background: #fff8fa; }
        .status { padding: 5px 14px; border-radius: 20px; font-size: 12px; font-weight: 700; text-transform: uppercase; display: inline-block; }
        .PENDING    { background: #ffeaa7; color: #d35400; }
        .PREPARING  { background: #a29bfe; color: white; }
        .READY      { background: #55efc4; color: #00b894; }
        .DELIVERED  { background: #dfe6e9; color: #636e72; }
        .CANCELLED  { background: #ff7675; color: white; }
        .btn-action { border: none; padding: 6px 14px; border-radius: 20px; cursor: pointer; font-size: 13px; font-weight: 600; transition: 0.2s; }
        .btn-cancel-order { background: #ff4757; color: white; }
        .btn-cancel-order:hover { background: #c0392b; }
        .btn-update-order { background: #00b894; color: white; }
        .btn-update-order:hover { background: #019875; }
        .empty-state { text-align: center; padding: 60px 20px; color: #b2bec3; }
        .empty-state h3 { font-size: 22px; margin-bottom: 10px; }
        .back-link { color: #ff85a2; text-decoration: none; font-weight: 600; display: inline-block; margin-bottom: 20px; }
        .back-link:hover { color: #ff5c8a; }
        .detail-sub { font-size: 12px; color: #b2bec3; margin-top: 3px; }
    </style>
</head>
<body>
    <div class="card">
        <a href="/" class="back-link">← Back to Home</a>
        <h2>🧾 My Orders</h2>

        <c:choose>
            <c:when test="${empty orders}">
                <div class="empty-state">
                    <h3>No orders yet!</h3>
                    <p>You haven't placed any orders. Start shopping and your orders will appear here.</p>
                    <a href="/" style="background:#ff85a2;color:white;padding:12px 30px;border-radius:50px;text-decoration:none;font-weight:600;display:inline-block;margin-top:10px;">Browse Products</a>
                </div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Items</th>
                            <th>Delivery To</th>
                            <th>Total Price</th>
                            <th>Payment</th>
                            <th>Status</th>
                            <th>Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr>
                                <td><strong>#${order.orderId}</strong></td>
                                <td>${order.itemId}</td>
                                <td>
                                    <c:if test="${not empty order.customerName}">
                                        <strong>${order.customerName}</strong>
                                        <div class="detail-sub">${order.phoneNumber}</div>
                                        <div class="detail-sub">${order.address}</div>
                                    </c:if>
                                    <c:if test="${empty order.customerName}">—</c:if>
                                </td>
                                <td><strong>Rs. <fmt:formatNumber value="${order.totalPrice}" maxFractionDigits="2"/></strong></td>
                                <td>
                                    <c:if test="${not empty order.paymentMethod}">${order.paymentMethod}</c:if>
                                    <c:if test="${empty order.paymentMethod}">—</c:if>
                                </td>
                                <td><span class="status ${order.status}">${order.status}</span></td>
                                <td style="font-size:13px;color:#636e72;">${order.orderDate}</td>
                                <td>
                                    <c:if test="${order.status == 'PENDING'}">
                                        <div style="display:flex;gap:8px;flex-wrap:wrap;">
                                            <form action="/cancel-order" method="post" style="margin:0;">
                                                <input type="hidden" name="orderId" value="${order.orderId}">
                                                <button type="submit" class="btn-action btn-cancel-order"
                                                    onclick="return confirm('Cancel this order?')">Cancel</button>
                                            </form>
                                        </div>
                                    </c:if>
                                    <c:if test="${order.status != 'PENDING'}">
                                        <span style="color:#b2bec3;font-size:13px;">No actions</span>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>

