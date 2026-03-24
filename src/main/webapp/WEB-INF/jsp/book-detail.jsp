<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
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
            <a href="${pageContext.request.contextPath}/books">Books</a>
            <a href="${pageContext.request.contextPath}/cart">Cart</a>
        </nav>
    </header>

    <div class="card">
        <c:if test="${not empty book.coverUrl}">
            <img class="detail-cover" src="${book.coverUrl}" alt="${book.title}">
        </c:if>
        <p class="muted">Author: ${book.author.name}</p>
        <c:if test="${not empty book.category}">
            <p class="muted">Category: ${book.category.name}</p>
        </c:if>
        <p class="muted">Rating: ${book.rating}</p>
        <p class="price">${book.price} VND</p>
        <p>${book.description}</p>
        <form method="post" action="${pageContext.request.contextPath}/books/cart/add/${book.id}">
            <button type="submit" class="btn primary">Add to cart</button>
        </form>
    </div>
</div>
</body>
</html>
