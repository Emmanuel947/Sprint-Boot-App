package com.bookstore.controller;

import com.bookstore.dto.BookAuthorDTO;
import com.bookstore.entity.Author;
import com.bookstore.entity.Book;
import com.bookstore.service.AuthorService;
import com.bookstore.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.validation.Valid;
import java.util.List;

@Controller
public class BookstoreController {

    private final AuthorService authorService;
    private final BookService bookService;

    @Autowired
    public BookstoreController(AuthorService authorService, BookService bookService) {
        this.authorService = authorService;
        this.bookService = bookService;
    }

    /* ======================== HOME ======================== */
    @GetMapping("/")
    public String home() {
        return "index";
    }

    /* ======================== AUTHORS ======================== */
    @GetMapping("/authors")
    public String listAuthors(Model model) {
        List<Author> authors = authorService.findAll();
        model.addAttribute("authors", authors);
        return "authors";
    }

    @GetMapping("/authors/add")
    public String showAddAuthorForm(Model model) {
        model.addAttribute("author", new Author());
        return "addAuthor";
    }

    @PostMapping("/authors/add")
    public String addAuthor(@Valid @ModelAttribute("author") Author author,
                            BindingResult bindingResult,
                            RedirectAttributes redirectAttributes,
                            Model model) {
        if (bindingResult.hasErrors()) {
            return "addAuthor";
        }
        try {
            authorService.save(author);
            redirectAttributes.addFlashAttribute("successMessage", "Author added successfully!");
        } catch (DataIntegrityViolationException ex) {
            model.addAttribute("errorMessage", "Integrity violation: could not save author. " + ex.getMessage());
            return "addAuthor";
        }
        return "redirect:/authors";
    }

    @GetMapping("/authors/edit/{id}")
    public String showEditAuthorForm(@PathVariable Long id, Model model) {
        Author author = authorService.findById(id);
        model.addAttribute("author", author);
        return "editAuthor";
    }

    @PostMapping("/authors/edit/{id}")
    public String updateAuthor(@PathVariable Long id,
                               @Valid @ModelAttribute("author") Author author,
                               BindingResult bindingResult,
                               RedirectAttributes redirectAttributes,
                               Model model) {
        if (bindingResult.hasErrors()) {
            return "editAuthor";
        }
        try {
            authorService.update(id, author);
            redirectAttributes.addFlashAttribute("successMessage", "Author updated successfully!");
        } catch (DataIntegrityViolationException ex) {
            model.addAttribute("errorMessage", "Integrity violation: could not update author. " + ex.getMessage());
            return "editAuthor";
        }
        return "redirect:/authors";
    }

    /* ======================== BOOKS ======================== */
    @GetMapping("/books")
    public String listBooks(Model model) {
        List<BookAuthorDTO> booksWithAuthors = bookService.findAllBooksWithAuthors();
        model.addAttribute("books", booksWithAuthors);
        return "books";
    }

    @GetMapping("/books/add")
    public String showAddBookForm(Model model) {
        model.addAttribute("book", new Book());
        model.addAttribute("authors", authorService.findAll());
        return "addBook";
    }

    @PostMapping("/books/add")
    public String addBook(@Valid @ModelAttribute("book") Book book,
                          BindingResult bindingResult,
                          RedirectAttributes redirectAttributes,
                          Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("authors", authorService.findAll());
            return "addBook";
        }
        try {
            bookService.save(book);
            redirectAttributes.addFlashAttribute("successMessage", "Book added successfully!");
        } catch (DataIntegrityViolationException ex) {
            model.addAttribute("errorMessage", "Integrity violation: could not save book. " + ex.getMessage());
            model.addAttribute("authors", authorService.findAll());
            return "addBook";
        }
        return "redirect:/books";
    }

    @GetMapping("/books/edit/{id}")
    public String showEditBookForm(@PathVariable Long id, Model model) {
        Book book = bookService.findById(id);
        model.addAttribute("book", book);
        model.addAttribute("authors", authorService.findAll());
        return "editBook";
    }

    @PostMapping("/books/edit/{id}")
    public String updateBook(@PathVariable Long id,
                             @Valid @ModelAttribute("book") Book book,
                             BindingResult bindingResult,
                             RedirectAttributes redirectAttributes,
                             Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("authors", authorService.findAll());
            return "editBook";
        }
        try {
            bookService.update(id, book);
            redirectAttributes.addFlashAttribute("successMessage", "Book updated successfully!");
        } catch (DataIntegrityViolationException ex) {
            model.addAttribute("errorMessage", "Integrity violation: could not update book. " + ex.getMessage());
            model.addAttribute("authors", authorService.findAll());
            return "editBook";
        }
        return "redirect:/books";
    }
}
