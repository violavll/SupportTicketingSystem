USE SupportTicketingDB;
GO

INSERT INTO Users (username, email, phone) VALUES
('Arta Krasniqi', 'arta@email.com', '044123456'),
('Driton Berisha', 'driton@email.com', '045234567'),
('Flora Ahmeti', 'flora@email.com', '046345678'),
('Genc Maloku', 'genc@email.com', '047456789');

INSERT INTO Agents (agent_name, email, department, hire_date) VALUES
('Ana Gashi', 'ana.gashi@company.com', 'Technical Support', '2022-01-15'),
('Besnik Hoxha', 'besnik.hoxha@company.com', 'Customer Service', '2021-06-20'),
('Era Limani', 'era.limani@company.com', 'Technical Support', '2023-03-10');

INSERT INTO Categories (category_name, description) VALUES
('Login Issues', 'Probleme me hyrjen në sistem'),
('Password Reset', 'Rivendosja e fjalëkalimit'),
('Bug Report', 'Raportim i gabimeve'),
('Feature Request', 'Kërkesë për funksionalitet të ri'),
('Billing', 'Probleme me faturim');

INSERT INTO Status (status_name) VALUES
('Open'), ('In Progress'), ('Resolved'), ('Closed');

INSERT INTO Tickets (user_id, agent_id, category_id, status_id, subject, description, priority, created_date, resolved_date) VALUES
(1, 1, 1, 3, 'Nuk mundem me hy në llogari', 'Përdoruesi ka harruar fjalëkalimin', 'Medium', '2024-01-10 09:00:00', '2024-01-10 11:30:00'),
(2, 2, 2, 4, 'Fjalëkalimi nuk funksionon', 'Nevojitet reset i fjalëkalimit', 'High', '2024-01-11 14:00:00', '2024-01-11 15:00:00'),
(3, 1, 3, 2, 'Aplikacioni bllokohet', 'Aplikacioni mbyllet papritur', 'Critical', '2024-01-12 10:00:00', NULL),
(1, 3, 4, 1, 'Dëshiroj raport të ri', 'Kam nevojë për export në Excel', 'Low', '2024-01-13 08:30:00', NULL),
(4, 2, 5, 3, 'Fatura e gabuar', 'Shuma në faturë nuk përputhet', 'High', '2024-01-14 16:00:00', '2024-01-15 09:00:00');

INSERT INTO Comments (ticket_id, agent_id, comment_text) VALUES
(1, 1, 'Kam resetuar fjalëkalimin. Ju lutem kontrolloni email-in.'),
(2, 2, 'Fjalëkalimi i ri është dërguar.'),
(3, 1, 'E kam identifikuar problemin. Po punoj për fix.');