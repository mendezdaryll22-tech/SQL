CREATE DATABASE HENRYBOK;
GO

USE HENRYBOK;
GO

CREATE TABLE Publisher (
    PublisherCode CHAR(3) PRIMARY KEY,
    PublisherName VARCHAR(30) NOT NULL,
    City VARCHAR(20)
);

CREATE TABLE Author (
    AuthorNum INT PRIMARY KEY,
    AuthorLast VARCHAR(15) NOT NULL,
    AuthorFirst VARCHAR(15) NOT NULL
);

CREATE TABLE Book (
    BookCode CHAR(4) PRIMARY KEY,
    Title VARCHAR(40) NOT NULL,
    PublisherCode CHAR(3) NOT NULL,
    Type CHAR(3),
    Price DECIMAL(5,2),
    Paperback CHAR(1),
    CONSTRAINT FK_Book_Publisher FOREIGN KEY (PublisherCode) REFERENCES Publisher(PublisherCode)
);

CREATE TABLE Wrote (
    BookCode CHAR(4),
    AuthorNum INT,
    Sequence INT,
    PRIMARY KEY (BookCode, AuthorNum),
    CONSTRAINT FK_Wrote_Book FOREIGN KEY (BookCode) REFERENCES Book(BookCode),
    CONSTRAINT FK_Wrote_Author FOREIGN KEY (AuthorNum) REFERENCES Author(AuthorNum)
);

CREATE TABLE Branch (
    BranchNum INT PRIMARY KEY,
    BranchName VARCHAR(30) NOT NULL,
    BranchLocation VARCHAR(20)
);

CREATE TABLE Copy (
    BookCode CHAR(4),
    BranchNum INT,
    CopyNum INT,
    Quality VARCHAR(10),
    Price DECIMAL(5,2),
    PRIMARY KEY (BookCode, BranchNum, CopyNum),
    CONSTRAINT FK_Copy_Book FOREIGN KEY (BookCode) REFERENCES Book(BookCode),
    CONSTRAINT FK_Copy_Branch FOREIGN KEY (BranchNum) REFERENCES Branch(BranchNum)
);
