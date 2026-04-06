<%--
  Created by IntelliJ IDEA.
  User: acer
  Date: 07/04/2026
  Time: 00:59
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<html>
<body>
<h2>Đăng nhập hệ thống</h2>
<p style="color:red">${error}</p> <%-- Hiển thị lỗi từ Request Scope --%>
<form action="login" method="post">
  User: <input type="text" name="username"><br>
  Pass: <input type="password" name="password"><br>
  <button type="submit">Login</button>
</form>
</body>
</html>
