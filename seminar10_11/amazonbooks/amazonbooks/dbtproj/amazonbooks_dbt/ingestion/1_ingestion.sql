-- Active: 1790669352760@@127.0.0.1@5432@amazonbooks_dbt
CREATE SCHEMA IF NOT EXISTS bronze;
DROP TABLE IF EXISTS bronze.books, bronze.occupations, bronze.education_levels,
                     bronze.users, bronze.ratings;

CREATE TABLE bronze.books (
    isbn VARCHAR(30),
    title VARCHAR(255),
    author VARCHAR(255),
    release_year VARCHAR(10),
    publisher VARCHAR(255),

    _source_file TEXT DEFAULT 'books.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE bronze.occupations (
    occupationId INT,
    name VARCHAR(25),

    _source_file TEXT DEFAULT 'occupations.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.education_levels (
    educationId INT,
    name VARCHAR(45),

    _source_file TEXT DEFAULT 'education_levels.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.users (
    userId INT,
    fName VARCHAR(45),
    lName VARCHAR(45),
    age INT,
    gender VARCHAR(10),
    occupationId INT,
    educationId INT,

    _source_file TEXT DEFAULT 'users.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.ratings (
    ISBN VARCHAR(30),
    userId INT,
    rating NUMERIC(10,2),
    timestamp TIMESTAMP,

    _source_file TEXT DEFAULT 'ratings.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


-- \copy bronze.books (isbn, title, author, release_year, publisher) FROM './data/books.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.books (isbn, title, author, release_year, publisher) FROM './data/books_clean.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.occupations (occupationId, name) FROM './data/occupations.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.education_levels (educationId, name) FROM './data/education_levels.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.users (userId, fName, lName, age, gender, occupationId, educationId) FROM './data/users.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
\copy bronze.ratings (ISBN, userId, rating, timestamp) FROM './data/ratings.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
