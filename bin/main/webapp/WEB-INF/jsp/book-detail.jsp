<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${book.title}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>${book.title}</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/books">Sách</a>
            <a href="${pageContext.request.contextPath}/cart">Giỏ hàng</a>
        </nav>
    </header>

    <div class="card">
        <p class="muted">Tác giả: ${book.author}</p>
        <p class="price">${book.price} đ</p>
        <p>${book.description}</p>
        <form method="post" action="${pageContext.request.contextPath}/books/cart/add/${book.id}">
            <button type="submit" class="btn primary">Thêm vào giỏ</button>
        </form>
    </div>
</div>
</body>
</html>
