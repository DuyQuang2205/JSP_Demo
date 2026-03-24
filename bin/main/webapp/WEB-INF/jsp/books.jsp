<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Book Store</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Nhà sách cơ bản</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/books">Sách</a>
            <a href="${pageContext.request.contextPath}/cart">Giỏ hàng</a>
            <a href="${pageContext.request.contextPath}/books/new">Thêm sách</a>
        </nav>
    </header>

    <section class="grid">
        <c:forEach var="book" items="${books}">
            <div class="card">
                <h3>${book.title}</h3>
                <p class="muted">${book.author}</p>
                <p class="price">${book.price} đ</p>
                <p>${book.description}</p>
                <div class="actions">
                    <a class="btn" href="${pageContext.request.contextPath}/books/${book.id}">Chi tiết</a>
                    <form method="post" action="${pageContext.request.contextPath}/books/cart/add/${book.id}">
                        <button type="submit" class="btn primary">Thêm vào giỏ</button>
                    </form>
                </div>
            </div>
        </c:forEach>
    </section>
</div>
</body>
</html>
