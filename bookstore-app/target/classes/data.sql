-- Insert 10 Authors
INSERT INTO authors (name, nationality, bio) VALUES
('George Orwell', 'British', 'English novelist and essayist, journalist and critic.'),
('J.K. Rowling', 'British', 'Author of the Harry Potter fantasy series.'),
('Ernest Hemingway', 'American', 'American novelist, short-story writer, and journalist.'),
('Jane Austen', 'British', 'English novelist known primarily for her six major novels.'),
('Gabriel García Márquez', 'Colombian', 'Colombian novelist, short-story writer, screenwriter, and journalist.'),
('Agatha Christie', 'British', 'English writer known for her sixty-six detective novels.'),
('F. Scott Fitzgerald', 'American', 'American novelist and short story writer.'),
('Harper Lee', 'American', 'American novelist best known for To Kill a Mockingbird.'),
('Leo Tolstoy', 'Russian', 'Russian writer who is regarded as one of the greatest authors of all time.'),
('Mark Twain', 'American', 'American writer, humorist, entrepreneur, publisher, and lecturer.');

-- Insert 10 Books (linked to authors by ID)
INSERT INTO books (title, genre, price, publication_year, isbn, author_id) VALUES
('1984', 'Dystopian', 15.99, 1949, '978-0451524935', 1),
('Animal Farm', 'Political satire', 12.50, 1945, '978-0451526342', 1),
('Harry Potter and the Sorcerer''s Stone', 'Fantasy', 24.99, 1997, '978-0590353427', 2),
('The Old Man and the Sea', 'Literary fiction', 14.00, 1952, '978-0684801223', 3),
('Pride and Prejudice', 'Romance', 11.99, 1813, '978-0141439518', 4),
('One Hundred Years of Solitude', 'Magic realism', 18.99, 1967, '978-0060883287', 5),
('Murder on the Orient Express', 'Mystery', 13.50, 1934, '978-0062693662', 6),
('The Great Gatsby', 'Tragedy', 14.99, 1925, '978-0743273565', 7),
('To Kill a Mockingbird', 'Southern Gothic', 16.50, 1960, '978-0061120084', 8),
('War and Peace', 'Historical fiction', 22.00, 1869, '978-0199232765', 9);
