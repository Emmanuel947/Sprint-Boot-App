package com.bookstore.service;

import com.bookstore.dto.BookAuthorDTO;
import com.bookstore.entity.Author;
import com.bookstore.entity.Book;
import com.bookstore.repository.BookRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import javax.persistence.EntityNotFoundException;
import java.math.BigDecimal;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @InjectMocks
    private BookService bookService;

    private Book book1;
    private Book book2;
    private Author author;

    @BeforeEach
    void setUp() {
        author = new Author(1L, "George Orwell", "British", "Bio", null);
        book1 = new Book(1L, "1984", "Dystopian", new BigDecimal("15.99"), 1949, "978-0451524935", author);
        book2 = new Book(2L, "Animal Farm", "Satire", new BigDecimal("12.50"), 1945, "978-0451526342", author);
    }

    @Test
    void testFindAll() {
        when(bookRepository.findAll()).thenReturn(Arrays.asList(book1, book2));
        List<Book> books = bookService.findAll();
        assertEquals(2, books.size());
        verify(bookRepository, times(1)).findAll();
    }

    @Test
    void testFindAllBooksWithAuthors() {
        BookAuthorDTO dto1 = new BookAuthorDTO(1L, "1984", "Dystopian", new BigDecimal("15.99"), 1949, "978-0451524935", 1L, "George Orwell", "British");
        BookAuthorDTO dto2 = new BookAuthorDTO(2L, "Animal Farm", "Satire", new BigDecimal("12.50"), 1945, "978-0451526342", 1L, "George Orwell", "British");
        when(bookRepository.findAllBooksWithAuthors()).thenReturn(Arrays.asList(dto1, dto2));
        List<BookAuthorDTO> result = bookService.findAllBooksWithAuthors();
        assertEquals(2, result.size());
        assertEquals("George Orwell", result.get(0).getAuthorName());
        verify(bookRepository, times(1)).findAllBooksWithAuthors();
    }

    @Test
    void testFindById_Success() {
        when(bookRepository.findById(1L)).thenReturn(Optional.of(book1));
        Book found = bookService.findById(1L);
        assertNotNull(found);
        assertEquals("1984", found.getTitle());
    }

    @Test
    void testFindById_NotFound() {
        when(bookRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(EntityNotFoundException.class, () -> bookService.findById(99L));
    }

    @Test
    void testSave() {
        Book newBook = new Book(null, "New Book", "Fiction", new BigDecimal("19.99"), 2020, "111-1111111111", author);
        when(bookRepository.save(any(Book.class))).thenReturn(new Book(3L, "New Book", "Fiction", new BigDecimal("19.99"), 2020, "111-1111111111", author));
        Book saved = bookService.save(newBook);
        assertNotNull(saved);
        assertEquals(3L, saved.getId());
        verify(bookRepository, times(1)).save(newBook);
    }

    @Test
    void testUpdate() {
        when(bookRepository.findById(1L)).thenReturn(Optional.of(book1));
        when(bookRepository.save(any(Book.class))).thenReturn(book1);
        Book updated = bookService.update(1L, new Book(null, "Updated Title", "Updated Genre", new BigDecimal("20.00"), 1950, "000-0000000000", author));
        assertEquals("Updated Title", book1.getTitle());
        assertEquals("Updated Genre", book1.getGenre());
        assertEquals(new BigDecimal("20.00"), book1.getPrice());
        verify(bookRepository, times(1)).findById(1L);
        verify(bookRepository, times(1)).save(book1);
    }

    @Test
    void testDeleteById() {
        doNothing().when(bookRepository).deleteById(1L);
        bookService.deleteById(1L);
        verify(bookRepository, times(1)).deleteById(1L);
    }
}
