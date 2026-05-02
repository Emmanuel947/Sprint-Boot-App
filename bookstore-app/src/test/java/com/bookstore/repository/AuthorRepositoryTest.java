package com.bookstore.repository;

import com.bookstore.entity.Author;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.autoconfigure.orm.jpa.TestEntityManager;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class AuthorRepositoryTest {

    @Autowired
    private TestEntityManager entityManager;

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    void testFindByName() {
        Author author = new Author(null, "Unique Author", "Nation", "Bio", null);
        entityManager.persistFlushFind(author);

        Optional<Author> found = authorRepository.findByName("Unique Author");
        assertTrue(found.isPresent());
        assertEquals("Unique Author", found.get().getName());
    }

    @Test
    void testFindByName_NotFound() {
        Optional<Author> found = authorRepository.findByName("NonExistent");
        assertFalse(found.isPresent());
    }
}
