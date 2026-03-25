<%@ page import="java.util.*, model.Book" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recommended Books</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2f3;
            margin: 0;
            padding: 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        h2 {
            margin-bottom: 20px;
            color: #333;
        }
        .books-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
            margin-top: 20px;
        }
        .book-card {
            background: white;
            padding: 15px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.15);
            width: 220px;
            text-align: center;
            transition: transform 0.3s ease-in-out;
        }
        .book-card:hover {
            transform: scale(1.05);
        }
        .book-card img {
            max-width: 100%;
            border-radius: 8px;
        }
        .book-card h4 {
            margin: 10px 0 5px;
            font-size: 1.1em;
            color: #444;
        }
        .book-card p {
            margin: 0;
            font-size: 0.9em;
            color: #555;
        }
    </style>
</head>
<body>
    <h2>Your Book Recommendations</h2>
    <div class="books-container">
        <%
            List<Book> recommendations = (List<Book>) request.getAttribute("recommendations");
            if (recommendations != null && !recommendations.isEmpty()) {
                for (Book book : recommendations) {
        %>
        <div class="book-card">
            <img src="<%= book.getImage() %>" alt="Book Image">
            <h4><%= book.getTitle() %></h4>
            <p><%= book.getAuthor() %></p>
        </div>
        <%
                }
            } else {
        %>
        <p>No recommendations available.</p>
        <%
            }
        %>
    </div>
</body>
</html>
