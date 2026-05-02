<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Books | Bookstore Manager</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="navbar-brand">📚 Bookstore Manager</a>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/">Home</a></li>
            <li><a href="${pageContext.request.contextPath}/authors">Authors</a></li>
            <li><a href="${pageContext.request.contextPath}/books">Books</a></li>
            <li><a href="${pageContext.request.contextPath}/h2-console" target="_blank">H2 Console</a></li>
        </ul>
    </nav>

    <div class="container">
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">${successMessage}</div>
        </c:if>

        <div class="card">
            <div class="card-header">
                <span class="card-title">All Books (with Author Join)</span>
                <a href="${pageContext.request.contextPath}/books/add" class="btn btn-success">+ Add Book</a>
            </div>
            <p style="color:var(--text-light); margin-bottom:1rem;">This table uses a custom inner join query between Book and Author entities.</p>
            <div class="table-responsive">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Book ID</th>
                            <th>Title</th>
                            <th>Genre</th>
                            <th>Price</th>
                            <th>Year</th>
                            <th>ISBN</th>
                            <th>Author ID</th>
                            <th>Author Name</th>
                            <th>Author Nationality</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="book" items="${books}">
                            <tr>
                                <td>${book.bookId}</td>
                                <td>${book.bookTitle}</td>
                                <td>${book.genre}</td>
                                <td>$${book.price}</td>
                                <td>${book.publicationYear}</td>
                                <td>${book.isbn}</td>
                                <td>${book.authorId}</td>
                                <td>${book.authorName}</td>
                                <td>${book.authorNationality}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/books/edit/${book.bookId}" class="btn btn-warning btn-sm">Edit</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty books}">
                            <tr>
                                <td colspan="10" class="text-center">No books found.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="footer">
        <p>&copy; 2024 Bookstore Manager. Built with Spring Boot, JPA, JSP & H2.</p>
    </div>
</body>
</html>
