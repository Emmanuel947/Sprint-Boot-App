package com.bookstore.repository;

import com.bookstore.dto.BookAuthorDTO;
import com.bookstore.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    /**
     * Custom query that performs an inner join between Book and Author
     * and returns a DTO projection with both entity details.
     */
    @Query("SELECT new com.bookstore.dto.BookAuthorDTO("
            + " b.id, b.title, b.genre, b.price, b.publicationYear, b.isbn,"
            + " a.id, a.name, a.nationality)"
            + " FROM Book b INNER JOIN b.author a")
    List<BookAuthorDTO> findAllBooksWithAuthors();

    List<Book> findByAuthorId(Long authorId);
}
