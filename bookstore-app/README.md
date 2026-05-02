# Bookstore Manager

A Spring Boot web application for managing **Authors** and **Books** with full Create, Read, and Update operations.

## Technologies
- **Spring Boot** 2.7.18
- **Spring Data JPA** with Hibernate
- **Spring MVC** + JSP / JSTL views
- **H2** embedded database
- **Bean Validation** (JSR-380)
- **JUnit 5** + **Mockito** for testing

## Project Structure
- `entity` — JPA domain classes (`Author`, `Book`) with `@OneToMany` / `@ManyToOne`
- `repository` — Spring Data JPA interfaces with a custom **inner join** JPQL query returning a DTO
- `service` — Business logic and transaction management
- `controller` — Spring MVC controllers for CRU operations
- `webapp/WEB-INF/jsp` — JSP views styled with CSS
- `resources/data.sql` — Seed data (10 authors + 10 books)

## How to Run

```bash
# Clone or extract the project, then:
cd bookstore-app
mvn spring-boot:run

# Open in browser
http://localhost:8080
```

Default H2 Console (for development):
- URL: `http://localhost:8080/h2-console`
- JDBC URL: `jdbc:h2:mem:bookstoredb`
- Username: `sa`
- Password: *(leave empty)*

## Application Endpoints
| Endpoint | Operation |
|----------|-----------|
| `/` | Home page |
| `/authors` | List all authors |
| `/authors/add` | Add new author |
| `/authors/edit/{id}` | Edit author |
| `/books` | List all books (with author inner join) |
| `/books/add` | Add new book |
| `/books/edit/{id}` | Edit book |
| `/h2-console` | H2 database console |

## Running Tests
```bash
mvn test
```

Tests cover:
- `AuthorServiceTest` / `BookServiceTest` — Mockito-based unit tests
- `AuthorRepositoryTest` / `BookRepositoryTest` — `@DataJpaTest` integration tests

## Key Features
1. **Database Population**: Auto-seeded with 10 authors and 10 books via `data.sql`
2. **Create**: Forms with Bean Validation and integrity violation handling
3. **Read**: Standard list view + custom JPQL inner join projecting to `BookAuthorDTO`
4. **Update**: Pre-populated forms with dropdown selects for relationships
5. **Exception Handling**: Global `@ControllerAdvice` for `EntityNotFoundException` and `DataIntegrityViolationException`
