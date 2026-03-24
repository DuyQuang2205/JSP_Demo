package com.example.bookstore.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

import com.example.bookstore.dto.BookForm;
import com.example.bookstore.model.Book;
import com.example.bookstore.service.BookService;

@Controller
@RequestMapping("/books")
@SessionAttributes("cart")
public class BookController {
    private final BookService bookService;

    public BookController(BookService bookService) {
        this.bookService = bookService;
    }

    @ModelAttribute("cart")
    public List<Book> cart() {
        return new ArrayList<>();
    }

    @GetMapping
    public String list(Model model) {
        model.addAttribute("books", bookService.findAll());
        return "books";
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model model) {
        Book book = bookService.findById(id).orElseThrow();
        model.addAttribute("book", book);
        return "book-detail";
    }

    @GetMapping("/new")
    public String createForm(Model model) {
        model.addAttribute("bookForm", new BookForm());
        return "book-form";
    }

    @PostMapping
    public String create(@ModelAttribute("bookForm") BookForm bookForm) {
        bookService.add(bookForm);
        return "redirect:/books";
    }

    @PostMapping("/cart/add/{id}")
    public String addToCart(@PathVariable Long id, @ModelAttribute("cart") List<Book> cart) {
        Book book = bookService.findById(id).orElseThrow();
        cart.add(book);
        return "redirect:/cart";
    }
}
