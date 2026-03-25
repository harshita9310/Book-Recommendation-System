package util;

import model.Book;

import java.util.List;
import java.util.ArrayList;

public class KNNRecommender {

    // Placeholder method (not needed in current genre-based recommendation)
    public List<Book> recommend(List<Book> books, String genre, int k) {
        List<Book> result = new ArrayList<>();
        for (Book book : books) {
            if (book.getGenre().equalsIgnoreCase(genre)) {
                result.add(book);
                if (result.size() == k) break;
            }
        }
        return result;
    }
}
