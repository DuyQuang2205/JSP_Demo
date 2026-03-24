<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add book</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Add new book</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/books">Books</a>
            <a href="${pageContext.request.contextPath}/cart">Cart</a>
        </nav>
    </header>

    <form class="form" method="post" action="${pageContext.request.contextPath}/books">
        <label>Title</label>
        <input type="text" name="title" required>

        <label>Author</label>
        <input type="text" name="authorName" required>

        <label>Category</label>
        <input type="text" name="categoryName" placeholder="e.g. Literature">

        <label>Price (VND)</label>
        <input type="number" name="price" min="0" step="1000" required>

        <label>Stock</label>
        <input type="number" name="stock" min="0" step="1" value="0">

        <label>Cover URL</label>
        <input type="url" name="coverUrl" placeholder="https://...">

        <label>Description</label>
        <textarea name="description" rows="4"></textarea>

        <button type="submit" class="btn primary">Save</button>
    </form>
</div>
</body>
</html>
