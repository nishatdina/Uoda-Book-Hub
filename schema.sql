-- =============================================================
-- Book Exchange Management System - Database Schema (reference)
-- Run this ONCE to create the database and tables from scratch.
-- If the tables already exist, skip this file.
-- =============================================================

CREATE DATABASE IF NOT EXISTS book_exchange
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE book_exchange;

-- ---------------------------------------------------------------
-- Users table
-- password_hash stores the PBKDF2 hash (never plain text)
-- is_admin = 1 means the user can access the Admin Panel
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
    user_id      INT AUTO_INCREMENT PRIMARY KEY,
    full_name    VARCHAR(100)        NOT NULL,
    email        VARCHAR(150)        NOT NULL UNIQUE,
    password_hash VARCHAR(300)       NOT NULL,
    is_admin     BOOLEAN             NOT NULL DEFAULT FALSE,
    created_at   DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------
-- Books table
-- owner_id links back to the user who added the book
-- image_path stores a relative path like "images/cover123.jpg"
-- status is either 'available' or 'exchanged'
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS books (
    book_id      INT AUTO_INCREMENT PRIMARY KEY,
    owner_id     INT                 NOT NULL,
    title        VARCHAR(200)        NOT NULL,
    author       VARCHAR(150)        NOT NULL,
    description  TEXT,
    image_path   VARCHAR(300),
    status       ENUM('available','exchanged') NOT NULL DEFAULT 'available',
    created_at   DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- ---------------------------------------------------------------
-- Exchange Requests table
-- requester_id is the user asking for the book
-- responded_at is set when the owner accepts or rejects
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS exchange_requests (
    request_id   INT AUTO_INCREMENT PRIMARY KEY,
    book_id      INT                 NOT NULL,
    requester_id INT                 NOT NULL,
    status       ENUM('pending','accepted','rejected') NOT NULL DEFAULT 'pending',
    requested_at DATETIME            NOT NULL DEFAULT CURRENT_TIMESTAMP,
    responded_at DATETIME,
    FOREIGN KEY (book_id)      REFERENCES books(book_id)  ON DELETE CASCADE,
    FOREIGN KEY (requester_id) REFERENCES users(user_id)  ON DELETE CASCADE
);

-- ---------------------------------------------------------------
-- To make a user an admin, run ONE line like this:
--   UPDATE users SET is_admin = TRUE WHERE email = 'your@email.com';
-- ---------------------------------------------------------------
