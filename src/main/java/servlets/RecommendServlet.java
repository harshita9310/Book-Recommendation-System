package servlets;

import dao.BookDAO;
import model.Book;
import util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/recommend")
public class RecommendServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String genre = request.getParameter("genre");

        try (Connection connection = DBConnection.getConnection()) {
            BookDAO bookDAO = new BookDAO(connection);
            List<Book> allBooks = bookDAO.getAllBooks();
            List<Book> recommendations = new ArrayList<>();

            for (Book book : allBooks) {
                if (book.getGenre().equalsIgnoreCase(genre)) {
                    recommendations.add(book);
                }
                if (recommendations.size() == 2) break;
            }

            request.setAttribute("recommendations", recommendations);
            request.getRequestDispatcher("recommend.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp"); // optional: create this page for fallback
        }
    }
}
