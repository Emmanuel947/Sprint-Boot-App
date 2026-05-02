package com.bookstore.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class BookAuthorDTO {

    private Long bookId;
    private String bookTitle;
    private String genre;
    private BigDecimal price;
    private Integer publicationYear;
    private String isbn;
    private Long authorId;
    private String authorName;
    private String authorNationality;
}
