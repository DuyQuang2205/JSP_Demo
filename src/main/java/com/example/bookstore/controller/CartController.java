package com.example.bookstore.controller;

import com.example.bookstore.model.Book;
import com.example.bookstore.service.BookService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.SessionAttributes;

import java.math.BigDecimal;
import java.util.List;

@Controller
@SessionAttributes("cart")
public class CartController {
    private final BookService bookService;

    public CartController(BookService bookService) {
        this.bookService = bookService;
    }

    @ModelAttribute("cart")
    public List<Book> cart() {
        return new java.util.ArrayList<>();
    }

    @GetMapping("/cart")
    public String viewCart(@ModelAttribute("cart") List<Book> cart, Model model) {
        model.addAttribute("cart", cart);
        model.addAttribute("total", cart.stream()
                .map(Book::getPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add));
        return "cart";
    }

    @PostMapping("/cart/remove/{id}")
    public String removeFromCart(@PathVariable Long id, @ModelAttribute("cart") List<Book> cart) {
        bookService.removeFromCart(cart, id);
        return "redirect:/cart";
    }
}
