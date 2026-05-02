<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Author | Bookstore Manager</title>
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
                <span class="card-title">Edit Author</span>
            </div>
            <form:form action="${pageContext.request.contextPath}/authors/edit/${author.id}" method="post" modelAttribute="author">
                <div class="form-group">
                    <label class="form-label">ID</label>
                    <input type="text" class="form-control" value="${author.id}" disabled />
                </div>
                <div class="form-group">
                    <label class="form-label">Name</label>
                    <form:input path="name" cssClass="form-control" />
                    <form:errors path="name" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <label class="form-label">Nationality</label>
                    <form:input path="nationality" cssClass="form-control" />
                    <form:errors path="nationality" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <label class="form-label">Bio</label>
                    <form:textarea path="bio" cssClass="form-control" rows="4" />
                    <form:errors path="bio" cssClass="invalid-feedback" />
                </div>
                <div class="form-group">
                    <button type="submit" class="btn btn-success">Update Author</button>
                    <a href="${pageContext.request.contextPath}/authors" class="btn btn-primary">Cancel</a>
                </div>
            </form:form>
        </div>
    </div>

    <div class="footer">
        <p>&copy; 2024 Bookstore Manager. Built with Spring Boot, JPA, JSP & H2.</p>
    </div>
</body>
</html>
