<%--
  Created by IntelliJ IDEA.
  User: acer
  Date: 07/04/2026
  Time: 01:00
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<html>
<head><title>Quản lý đơn hàng</title></head>
<body>
<h3>Xin chào, ${sessionScope.loggedUser}! (Vai trò: ${sessionScope.role})</h3>
<a href="logout">Đăng xuất</a>
<hr>

<table border="1" cellpadding="10">
  <tr>
    <th>Mã đơn</th><th>Sản phẩm</th><th>Tổng tiền</th><th>Ngày đặt</th>
  </tr>
  <c:forEach items="${orderList}" var="order">
    <tr>
      <td>${order.id}</td>
      <td><c:out value="${order.productName}"/></td>
      <td><fmt:formatNumber value="${order.amount}" type="currency" currencySymbol="VNĐ"/></td>
      <td><fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy"/></td>
    </tr>
  </c:forEach>
</table>

<h4>Tổng lượt xem toàn hệ thống: ${applicationScope.totalViewCount}</h4>
</body>
</html>
