-- MySQL reference schema for the Group Chat Application.
-- The supplied runnable prototype uses data/db.json so beginners can run it
-- without installing MySQL. This schema documents the relational design.
CREATE DATABASE IF NOT EXISTS group_chat_app;
USE group_chat_app;

CREATE TABLE Users (
  user_id CHAR(36) PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('user','system_admin') NOT NULL DEFAULT 'user',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Groups (
  group_id CHAR(36) PRIMARY KEY,
  group_name VARCHAR(100) NOT NULL,
  description VARCHAR(500),
  invite_code VARCHAR(12) NOT NULL UNIQUE,
  created_by CHAR(36) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (created_by) REFERENCES Users(user_id)
);
CREATE TABLE Group_Members (
  member_id CHAR(36) PRIMARY KEY,
  group_id CHAR(36) NOT NULL,
  user_id CHAR(36) NOT NULL,
  member_role ENUM('member','admin') NOT NULL DEFAULT 'member',
  joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY unique_group_member (group_id,user_id),
  FOREIGN KEY (group_id) REFERENCES Groups(group_id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);
CREATE TABLE Messages (
  message_id CHAR(36) PRIMARY KEY,
  group_id CHAR(36) NOT NULL,
  sender_id CHAR(36) NOT NULL,
  content TEXT NOT NULL,
  sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (group_id) REFERENCES Groups(group_id) ON DELETE CASCADE,
  FOREIGN KEY (sender_id) REFERENCES Users(user_id)
);
CREATE TABLE Attachments (
  attachment_id CHAR(36) PRIMARY KEY,
  message_id CHAR(36) NOT NULL,
  file_name VARCHAR(255) NOT NULL,
  file_type VARCHAR(100),
  file_url VARCHAR(500) NOT NULL,
  uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (message_id) REFERENCES Messages(message_id) ON DELETE CASCADE
);
CREATE TABLE Message_Reports (
  report_id CHAR(36) PRIMARY KEY,
  message_id CHAR(36) NOT NULL,
  reporter_id CHAR(36) NOT NULL,
  reason VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (message_id) REFERENCES Messages(message_id) ON DELETE CASCADE,
  FOREIGN KEY (reporter_id) REFERENCES Users(user_id)
);
