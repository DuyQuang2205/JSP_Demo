<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thêm sách</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>Thêm sách mới</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/books">Sách</a>
            <a href="${pageContext.request.contextPath}/cart">Giỏ hàng</a>
        </nav>
    </header>

    <form class="form" method="post" action="${pageContext.request.contextPath}/books">
        <label>Tên sách</label>
        <input type="text" name="title" required>

        <label>Tác giả</label>
        <input type="text" name="author" required>

        <label>Giá (VND)</label>
        <input type="number" name="price" min="0" step="1000" required>

        <label>Mô tả</label>
        <textarea name="description" rows="4"></textarea>

        <button type="submit" class="btn primary">Lưu</button>
    </form>
</div>
</body>
</html>
