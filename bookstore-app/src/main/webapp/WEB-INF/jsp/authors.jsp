<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Authors | Bookstore Manager</title>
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
                <span class="card-title">All Authors</span>
                <a href="${pageContext.request.contextPath}/authors/add" class="btn btn-success">+ Add Author</a>
            </div>
            <div class="table-responsive">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Nationality</th>
                            <th>Bio</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="author" items="${authors}">
                            <tr>
                                <td>${author.id}</td>
                                <td>${author.name}</td>
                                <td>${author.nationality}</td>
                                <td>${author.bio}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/authors/edit/${author.id}" class="btn btn-warning btn-sm">Edit</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty authors}">
                            <tr>
                                <td colspan="5" class="text-center">No authors found.</td>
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
