package com.bookstore.service;

import com.bookstore.entity.Author;
import com.bookstore.repository.AuthorRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import javax.persistence.EntityNotFoundException;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    private Author author1;
    private Author author2;

    @BeforeEach
    void setUp() {
        author1 = new Author(1L, "George Orwell", "British", "Famous for dystopian novels", null);
        author2 = new Author(2L, "Jane Austen", "British", "Known for romantic fiction", null);
    }

    @Test
    void testFindAll() {
        when(authorRepository.findAll()).thenReturn(Arrays.asList(author1, author2));
        List<Author> authors = authorService.findAll();
        assertEquals(2, authors.size());
        verify(authorRepository, times(1)).findAll();
    }

    @Test
    void testFindById_Success() {
        when(authorRepository.findById(1L)).thenReturn(Optional.of(author1));
        Author found = authorService.findById(1L);
        assertNotNull(found);
        assertEquals("George Orwell", found.getName());
    }

    @Test
    void testFindById_NotFound() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(EntityNotFoundException.class, () -> authorService.findById(99L));
    }

    @Test
    void testSave() {
        Author newAuthor = new Author(null, "New Author", "American", "Bio here", null);
        when(authorRepository.save(any(Author.class))).thenReturn(new Author(3L, "New Author", "American", "Bio here", null));
        Author saved = authorService.save(newAuthor);
        assertNotNull(saved);
        assertEquals(3L, saved.getId());
        verify(authorRepository, times(1)).save(newAuthor);
    }

    @Test
    void testUpdate() {
        when(authorRepository.findById(1L)).thenReturn(Optional.of(author1));
        when(authorRepository.save(any(Author.class))).thenReturn(author1);
        Author updated = authorService.update(1L, new Author(null, "Updated Name", "Updated Nation", "Updated Bio", null));
        assertEquals("Updated Name", author1.getName());
        assertEquals("Updated Nation", author1.getNationality());
        verify(authorRepository, times(1)).findById(1L);
        verify(authorRepository, times(1)).save(author1);
    }

    @Test
    void testDeleteById() {
        doNothing().when(authorRepository).deleteById(1L);
        authorService.deleteById(1L);
        verify(authorRepository, times(1)).deleteById(1L);
    }
}
