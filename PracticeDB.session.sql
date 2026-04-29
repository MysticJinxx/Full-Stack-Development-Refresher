CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    UserName VARCHAR(100),
    Email VARCHAR(150)
);

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);

CREATE TABLE Tasks (
    TaskID INT PRIMARY KEY,
    UserID INT,
    CategoryID INT,
    Title VARCHAR(200),
    Priority VARCHAR(20),
    CreatedAt DATETIME,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

INSERT INTO Users VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com');

INSERT INTO Categories VALUES
(1, 'Work'),
(2, 'Personal'),
(3, 'Urgent');

INSERT INTO Tasks VALUES
(1, 1, 1, 'Finish Report', 'High', '2024-01-01'),
(2, 1, 2, 'Buy groceries', 'Low', '2024-01-02'),
(3, 2, 1, 'Email Client', 'Medium', '2024-01-03'),
(4, 3, 3, 'Pay bills', 'High', '2024-01-04'),
(5, 2, 3, 'Server restart', 'High', '2024-01-05');

SELECT t.Title, u.UserName
FROM Tasks t
JOIN Users u ON t.UserID = u.UserID