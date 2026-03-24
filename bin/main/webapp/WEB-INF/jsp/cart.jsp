<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Giỏ hàng</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Giỏ hàng</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/books">Sách</a>
            <a href="${pageContext.request.contextPath}/books/new">Thêm sách</a>
        </nav>
    </header>

    <c:choose>
        <c:when test="${empty cart}">
            <p>Giỏ hàng đang trống.</p>
        </c:when>
        <c:otherwise>
            <table class="table">
                <thead>
                <tr>
                    <th>Tên sách</th>
                    <th>Tác giả</th>
                    <th>Giá</th>
                    <th></th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="book" items="${cart}">
                    <tr>
                        <td>${book.title}</td>
                        <td>${book.author}</td>
                        <td>${book.price} đ</td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/cart/remove/${book.id}">
                                <button type="submit" class="btn">Xóa</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            <div class="total">Tổng: <strong>${total} đ</strong></div>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>
