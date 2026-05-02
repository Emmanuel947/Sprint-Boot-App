<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Book | Bookstore Manager</title>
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
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">${errorMessage}</div>
        </c:if>

        <div class="card">
            <div class="card-header">
                <span class="card-title">Edit Book</span>
            </div>
            <form:form action="${pageContext.request.contextPath}/books/edit/${book.id}" method="post" modelAttribute="book">
                <div class="form-group">
                    <label class="form-label">ID</label>
                    <input type="text" class="form-control" value="${book.id}" disabled />
                </div>
                <div class="form-group">
                    <label class="form-label">Title</label>
                    <form:input path="title" cssClass="form-control" />
                    <form:errors path="title" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <label class="form-label">Genre</label>
                    <form:input path="genre" cssClass="form-control" />
                    <form:errors path="genre" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <label class="form-label">Price</label>
                    <form:input path="price" type="number" step="0.01" cssClass="form-control" />
                    <form:errors path="price" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <label class="form-label">Publication Year</label>
                    <form:input path="publicationYear" type="number" cssClass="form-control" />
                    <form:errors path="publicationYear" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <label class="form-label">ISBN</label>
                    <form:input path="isbn" cssClass="form-control" />
                    <form:errors path="isbn" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <label class="form-label">Author</label>
                    <form:select path="author.id" cssClass="form-control">
                        <form:option value="" label="-- Select Author --" />
                        <c:forEach var="a" items="${authors}">
                            <form:option value="${a.id}" label="${a.name}" selected="${a.id == book.author.id ? 'selected' : ''}" />
                        </c:forEach>
                    </form:select>
                    <form:errors path="author.id" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <button type="submit" class="btn btn-success">Update Book</button>
                    <a href="${pageContext.request.contextPath}/books" class="btn btn-primary">Cancel</a>
                </div>
            </form:form>
        </div>
    </div>

    <div class="footer">
        <p>&copy; 2024 Bookstore Manager. Built with Spring Boot, JPA, JSP & H2.</p>
    </div>
</body>
</html>
