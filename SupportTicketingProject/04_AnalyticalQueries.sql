USE SupportTicketingDB;
GO

-- Query 1: Numri i ticket-eve sipas statusit
SELECT 
    s.status_name,
    COUNT(t.ticket_id) as total_tickets
FROM Tickets t
JOIN Status s ON t.status_id = s.status_id
GROUP BY s.status_name;

-- Query 2: Performanca e agjentëve
SELECT 
    a.agent_name,
    COUNT(t.ticket_id) as tickets_handled,
    AVG(DATEDIFF(HOUR, t.created_date, t.resolved_date)) as avg_hours_to_resolve
FROM Agents a
LEFT JOIN Tickets t ON a.agent_id = t.agent_id
GROUP BY a.agent_name;

-- Query 3: Kategoritë më të kërkuara
SELECT 
    c.category_name,
    COUNT(t.ticket_id) as total_tickets
FROM Categories c
LEFT JOIN Tickets t ON c.category_id = t.category_id
GROUP BY c.category_name
ORDER BY total_tickets DESC;