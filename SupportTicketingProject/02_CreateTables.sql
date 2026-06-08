USE SupportTicketingDB;
GO

CREATE TABLE Users (
    user_id INT PRIMARY KEY IDENTITY(1,1),
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    created_date DATETIME DEFAULT GETDATE()
);

CREATE TABLE Agents (
    agent_id INT PRIMARY KEY IDENTITY(1,1),
    agent_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    hire_date DATE
);

CREATE TABLE Categories (
    category_id INT PRIMARY KEY IDENTITY(1,1),
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Status (
    status_id INT PRIMARY KEY IDENTITY(1,1),
    status_name VARCHAR(50) NOT NULL
);

CREATE TABLE Tickets (
    ticket_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    agent_id INT FOREIGN KEY REFERENCES Agents(agent_id),
    category_id INT FOREIGN KEY REFERENCES Categories(category_id),
    status_id INT FOREIGN KEY REFERENCES Status(status_id),
    subject VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    priority VARCHAR(20) CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
    created_date DATETIME DEFAULT GETDATE(),
    updated_date DATETIME,
    resolved_date DATETIME
);

CREATE TABLE Comments (
    comment_id INT PRIMARY KEY IDENTITY(1,1),
    ticket_id INT FOREIGN KEY REFERENCES Tickets(ticket_id),
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    agent_id INT FOREIGN KEY REFERENCES Agents(agent_id),
    comment_text TEXT NOT NULL,
    created_date DATETIME DEFAULT GETDATE()
);