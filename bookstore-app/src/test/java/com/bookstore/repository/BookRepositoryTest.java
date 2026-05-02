package com.bookstore.repository;

import com.bookstore.dto.BookAuthorDTO;
import com.bookstore.entity.Author;
import com.bookstore.entity.Book;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.autoconfigure.orm.jpa.TestEntityManager;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class BookRepositoryTest {

    @Autowired
    private TestEntityManager entityManager;

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    void testFindAllBooksWithAuthors() {
        // Arrange
        Author author = new Author(null, "Test Author", "Test Nation", "Test Bio", null);
        author = entityManager.persistFlushFind(author);

        Book book = new Book(null, "Test Book", "Fiction", new BigDecimal("9.99"), 2020, "123-4567890123", author);
        entityManager.persistFlushFind(book);

        // Act
        List<BookAuthorDTO> result = bookRepository.findAllBooksWithAuthors();

        // Assert
        assertFalse(result.isEmpty());
        BookAuthorDTO dto = result.stream()
                .filter(b -> b.getBookTitle().equals("Test Book"))
                .findFirst()
                .orElse(null);
        assertNotNull(dto);
        assertEquals("Test Author", dto.getAuthorName());
        assertEquals("Test Nation", dto.getAuthorNationality());
    }

    @Test
    void testFindByAuthorId() {
        Author author = new Author(null, "Author Two", "Nation Two", "Bio Two", null);
        author = entityManager.persistFlushFind(author);

        Book book = new Book(null, "Book Two", "Genre", new BigDecimal("12.00"), 2021, "999-9999999999", author);
        entityManager.persistFlushFind(book);

        List<Book> books = bookRepository.findByAuthorId(author.getId());
        assertEquals(1, books.size());
        assertEquals("Book Two", books.get(0).getTitle());
    }
}
