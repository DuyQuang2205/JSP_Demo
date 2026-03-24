package com.example.bookstore.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import com.example.bookstore.dto.BookForm;
import com.example.bookstore.model.Author;
import com.example.bookstore.model.Book;
import com.example.bookstore.model.Category;
import com.example.bookstore.repository.AuthorRepository;
import com.example.bookstore.repository.BookRepository;
import com.example.bookstore.repository.CategoryRepository;

@Service
public class BookService {
    private final BookRepository bookRepository;
    private final AuthorRepository authorRepository;
    private final CategoryRepository categoryRepository;

    public BookService(BookRepository bookRepository, AuthorRepository authorRepository, CategoryRepository categoryRepository) {
        this.bookRepository = bookRepository;
        this.authorRepository = authorRepository;
        this.categoryRepository = categoryRepository;
    }

    public List<Book> findAll() {
        return bookRepository.findAll();
    }

    public Optional<Book> findById(Long id) {
        return bookRepository.findById(id);
    }

    public Book add(BookForm form) {
        Author author = resolveAuthor(form.getAuthorName());
        Category category = resolveCategory(form.getCategoryName());

        Book book = new Book();
        book.setTitle(form.getTitle());
        book.setAuthor(author);
        book.setCategory(category);
        book.setPrice(form.getPrice());
        Integer stock = form.getStock();
        book.setStock(stock == null ? 0 : stock);
        book.setRating(BigDecimal.ZERO);
        book.setCoverUrl(form.getCoverUrl());
        book.setDescription(form.getDescription());
        return bookRepository.save(book);
    }

    public void removeFromCart(List<Book> cart, Long id) {
        cart.removeIf(book -> book.getId().equals(id));
    }

    public long count() {
        return bookRepository.count();
    }

    private Author resolveAuthor(String authorName) {
        if (!StringUtils.hasText(authorName)) {
            return authorRepository.findById(1L).orElseThrow();
        }
        return authorRepository.findByNameIgnoreCase(authorName.trim())
                .orElseGet(() -> authorRepository.save(new Author(authorName.trim())));
    }

    private Category resolveCategory(String categoryName) {
        if (!StringUtils.hasText(categoryName)) {
            return null;
        }
        return categoryRepository.findByNameIgnoreCase(categoryName.trim())
                .orElseGet(() -> categoryRepository.save(new Category(categoryName.trim())));
    }
}
