CREATE TABLE member (
    member_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    dob DATE,
    address VARCHAR(255),
    status VARCHAR(10) NOT NULL DEFAULT 'active', -- active/inactive
    join_date TIMESTAMP DEFAULT NOW()
);

CREATE TABLE author (
    author_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    biography TEXT
);

CREATE TABLE category (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE book (
    book_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES category(category_id), -- Mối quan hệ 1-N: Thể loại - Sách
    isbn VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    year_published INT,
    publisher VARCHAR(100),
    total_copies INT NOT NULL CHECK (total_copies >= 0),
    available_copies INT NOT NULL CHECK (available_copies >= 0)
);

CREATE TABLE book_author (
    book_id INT REFERENCES book(book_id) ON DELETE CASCADE,
    author_id INT REFERENCES author(author_id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, author_id)
);

CREATE TABLE borrowing_slip (
    slip_id SERIAL PRIMARY KEY,
    member_id INT NOT NULL REFERENCES member(member_id), -- Mối quan hệ 1-N: Thành viên - Phiếu mượn
    borrow_date TIMESTAMP DEFAULT NOW(),
    due_date TIMESTAMP NOT NULL,
    actual_return_date TIMESTAMP -- NULL nếu chưa trả
);


CREATE TABLE slip_detail (
    slip_detail_id SERIAL PRIMARY KEY,
    slip_id INT NOT NULL REFERENCES borrowing_slip(slip_id) ON DELETE CASCADE,
    book_id INT NOT NULL REFERENCES book(book_id),
    -- Đảm bảo không mượn cùng 1 cuốn sách 2 lần trong cùng 1 phiếu
    UNIQUE (slip_id, book_id)
);