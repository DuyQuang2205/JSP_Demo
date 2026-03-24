<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Cart</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Cart</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/books">Books</a>
            <a href="${pageContext.request.contextPath}/books/new">Add Book</a>
        </nav>
    </header>

    <c:choose>
        <c:when test="${empty cart}">
            <p>Your cart is empty.</p>
        </c:when>
        <c:otherwise>
            <table class="table">
                <thead>
                <tr>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Price</th>
                    <th></th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="book" items="${cart}">
                    <tr>
                        <td>${book.title}</td>
                        <td>${book.author.name}</td>
                        <td>${book.price} VND</td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/cart/remove/${book.id}">
                                <button type="submit" class="btn">Remove</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            <div class="total">Total: <strong>${total} VND</strong></div>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>
