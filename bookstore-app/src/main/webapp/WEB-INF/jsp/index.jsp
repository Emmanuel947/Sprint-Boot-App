<%@ include file="header.jsp" %>

<div class="container">
    <div class="card hero">
        <h1>Welcome to Bookstore Manager</h1>
        <p>Manage your Authors and Books effortlessly with our Spring Boot powered application.</p>
        <div class="action-buttons">
            <a href="${pageContext.request.contextPath}/authors" class="btn btn-primary">View Authors</a>
            <a href="${pageContext.request.contextPath}/books" class="btn btn-success">View Books</a>
            <a href="${pageContext.request.contextPath}/authors/add" class="btn btn-warning">Add Author</a>
            <a href="${pageContext.request.contextPath}/books/add" class="btn btn-primary">Add Book</a>
        </div>
    </div>

        <div class="card">
        <h2 class="card-title text-center">Features</h2>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1.5rem; margin-top: 1rem;">
            <div style="text-align:center; padding:1rem; border: 1px solid #e5e7eb; border-radius: 8px;">
                <div style="font-size:1.2rem; margin-bottom:0.5rem; color: #27ae60; font-weight: bold; text-transform: uppercase; letter-spacing: 1px;">Create</div>
                <p style="color:#6b7280; font-size:0.95rem;">Add new Authors and Books through intuitive forms.</p>
            </div>
            <div style="text-align:center; padding:1rem; border: 1px solid #e5e7eb; border-radius: 8px;">
                <div style="font-size:1.2rem; margin-bottom:0.5rem; color: #3498db; font-weight: bold; text-transform: uppercase; letter-spacing: 1px;">Read</div>
                <p style="color:#6b7280; font-size:0.95rem;">Browse all records and view joined Book-Author data.</p>
            </div>
            <div style="text-align:center; padding:1rem; border: 1px solid #e5e7eb; border-radius: 8px;">
                <div style="font-size:1.2rem; margin-bottom:0.5rem; color: #f39c12; font-weight: bold; text-transform: uppercase; letter-spacing: 1px;">Update</div>
                <p style="color:#6b7280; font-size:0.95rem;">Modify existing Author and Book details seamlessly.</p>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
