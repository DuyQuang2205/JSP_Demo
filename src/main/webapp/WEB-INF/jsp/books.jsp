<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Orion Bookstore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header class="site-header">
    <div class="container header-content">
        <div class="logo">Orion <span>Bookstore</span></div>
        <nav class="nav">
            <a href="#featured">Featured</a>
            <a href="#bestseller">Best sellers</a>
            <a href="#categories">Categories</a>
            <a href="#newsletter">Contact</a>
        </nav>
        <div class="header-actions">
            <input type="text" placeholder="Search books...">
            <a class="btn ghost" href="${pageContext.request.contextPath}/cart">Cart</a>
            <a class="btn primary" href="${pageContext.request.contextPath}/books/new">Add Book</a>
        </div>
    </div>
</header>

<section class="hero">
    <div class="container hero-content">
        <div class="hero-text">
            <h1>Discover curated reads for your next chapter</h1>
            <p>Explore modern classics, best sellers, and handpicked collections with fast delivery and smart recommendations.</p>
            <div class="hero-actions">
                <a class="btn primary" href="#featured">Shop now</a>
                <a class="btn ghost" href="#bestseller">View deals</a>
            </div>
            <div class="hero-stats">
                <div>
                    <strong>20k+</strong>
                    <span>Quality titles</span>
                </div>
                <div>
                    <strong>4.9/5</strong>
                    <span>Customer rating</span>
                </div>
                <div>
                    <strong>2 hrs</strong>
                    <span>City delivery</span>
                </div>
            </div>
        </div>
        <div class="hero-card">
            <div class="badge">-30%</div>
            <h3>Skill Builder Bundle</h3>
            <p>Five inspiring books to kick-start a productive year.</p>
            <button class="btn light" type="button">Add to cart</button>
        </div>
    </div>
</section>

<section id="featured" class="section">
    <div class="container">
        <div class="section-header">
            <h2>Featured books</h2>
            <p>Handpicked titles readers love this month.</p>
        </div>
        <div class="book-grid">
            <c:choose>
                <c:when test="${empty books}">
                    <p>No books available yet.</p>
                </c:when>
                <c:otherwise>
                    <c:forEach var="book" items="${books}">
                        <article class="book-card">
                            <div class="cover">
                                <c:choose>
                                    <c:when test="${not empty book.coverUrl}">
                                        <img src="${book.coverUrl}" alt="${book.title}">
                                    </c:when>
                                    <c:otherwise>
                                        <span>${book.title}</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="book-info">
                                <h3>${book.title}</h3>
                                <p class="author">Author: ${book.author.name}</p>
                                <div class="rating">★ ${book.rating}</div>
                                <div class="price">${book.price} VND</div>
                                <div class="actions">
                                    <a class="btn ghost" href="${pageContext.request.contextPath}/books/${book.id}">Details</a>
                                    <form method="post" action="${pageContext.request.contextPath}/books/cart/add/${book.id}">
                                        <button type="submit" class="btn primary">Add to cart</button>
                                    </form>
                                </div>
                            </div>
                        </article>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<section id="bestseller" class="section light">
    <div class="container">
        <div class="section-header">
            <h2>Best sellers</h2>
            <p>The most loved titles in our community.</p>
        </div>
        <div class="book-list">
            <c:choose>
                <c:when test="${empty books}">
                    <p>No books available yet.</p>
                </c:when>
                <c:otherwise>
                    <c:forEach var="book" items="${books}" varStatus="status">
                        <c:if test="${status.index < 3}">
                            <div class="book-row">
                                <div class="row-cover">${status.index + 1}</div>
                                <div>
                                    <h3>${book.title}</h3>
                                    <p class="muted">${book.author.name}</p>
                                </div>
                                <div class="price">${book.price} VND</div>
                                <a class="btn ghost" href="${pageContext.request.contextPath}/books/${book.id}">Details</a>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<section id="categories" class="section">
    <div class="container">
        <div class="section-header">
            <h2>Popular categories</h2>
            <p>Find your next read by topic.</p>
        </div>
        <div class="category-grid">
            <div class="category-card">
                <h3>Personal growth</h3>
                <p>Habits, productivity, and mindset shifts.</p>
            </div>
            <div class="category-card">
                <h3>Literature</h3>
                <p>Novels, short stories, and timeless classics.</p>
            </div>
            <div class="category-card">
                <h3>Business</h3>
                <p>Startups, marketing, and personal finance.</p>
            </div>
            <div class="category-card">
                <h3>Science</h3>
                <p>Technology, history, and big ideas.</p>
            </div>
        </div>
    </div>
</section>

<section id="newsletter" class="newsletter">
    <div class="container newsletter-content">
        <div>
            <h2>Get weekly offers</h2>
            <p>Subscribe to receive new releases and member-only discounts.</p>
        </div>
        <form class="newsletter-form">
            <input type="email" placeholder="Your email" required>
            <button class="btn primary" type="submit">Subscribe</button>
        </form>
    </div>
</section>

<footer class="site-footer">
    <div class="container footer-grid">
        <div>
            <h3>Orion Bookstore</h3>
            <p>A modern online bookstore with fast delivery across Vietnam.</p>
        </div>
        <div>
            <h4>Contact</h4>
            <p>Hotline: 1900 9999</p>
            <p>Email: support@orionbooks.vn</p>
        </div>
        <div>
            <h4>Opening hours</h4>
            <p>08:00 - 21:00 (Mon - Sun)</p>
        </div>
    </div>
    <p class="copyright">© 2026 Orion Bookstore. All rights reserved.</p>
</footer>
</body>
</html>
