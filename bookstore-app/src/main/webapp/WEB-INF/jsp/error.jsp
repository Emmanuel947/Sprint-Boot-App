<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error | Bookstore Manager</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="navbar-brand">📚 Bookstore Manager</a>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/">Home</a></li>
            <li><a href="${pageContext.request.contextPath}/authors">Authors</a></li>
            <li><a href="${pageContext.request.contextPath}/books">Books</a></li>
        </ul>
    </nav>

    <div class="container">
        <div class="card" style="text-align:center; padding:3rem;">
            <div style="font-size:4rem; margin-bottom:1rem;">⚠️</div>
            <h1 style="color:var(--danger); margin-bottom:1rem;">${errorTitle}</h1>
            <p style="color:var(--text-light); font-size:1.1rem; margin-bottom:1.5rem;">${errorMessage}</p>
            <p style="color:var(--text-light); font-size:0.9rem; margin-bottom:2rem;">Request URI: ${requestUri}</p>
            <a href="${pageContext.request.contextPath}/" class="btn btn-primary">Go Home</a>
        </div>
    </div>

    <div class="footer">
        <p>&copy; 2024 Bookstore Manager. Built with Spring Boot, JPA, JSP & H2.</p>
    </div>
</body>
</html>
