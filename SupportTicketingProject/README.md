-- Customer Support Ticketing System --

1. Përshkrimi
Një sistem i plotë menaxhimi i ticket-eve të mbështetjes teknike (Support Tickets) i ndërtuar me SQL Server. Projekti demonstron dizajnimin e databazave relacionale, menaxhimin e të dhënave dhe analizën e tyre përmes query-ve komplekse T-SQL.

2. Karakteristikat Kryesore
- Arkitekturë Relacionale: Dizajnim i normalizuar me 6 tabela të lidhura.
- Integritet i të Dhënave: Përdorimi i Foreign Keys për të ruajtur konsistencën e të dhënave.
- Analizë e Avancuar: Query komplekse për raportim, monitorim të SLA-së dhe analizë të performancës.
- Të Dhëna Testuese: Dataset i plotë me përdorues, agjentë, kategori dhe ticket-a për demonstrim.

3. Struktura e Databazës 
Sistemi përbëhet nga 6 tabela kryesore:
- Users: Informacioni i klientëve/përdoruesve.
- Agents: Stafi i mbështetjes teknike dhe departamentet e tyre.
- Categories: Llojet e problemeve (Login Issues, Bug Report, etj.).
- Status: Gjendja e ticket-eve (Open, In Progress, Resolved, Closed).
- Tickets: Tabela qendrore që lidh klientët, agjentët, kategoritë dhe prioritetin.
- Comments: Historiku i komunikimit dhe zgjidhjes për çdo ticket.

4. Teknologjitë e Përdorura
- Database Engine: Microsoft SQL Server 17.0
- Query Language: T-SQL (Transact-SQL)
- IDE: SQL Server Management Studio (SSMS)

5. Si ta ekzekutosh projektin

Projekti është i ndarë në 4 skripta SQL që duhet ekzekutuar në rend:

1. Krijo Databazën: Ekzekuto `01_CreateDatabase.sql`
2. Krijo Tabelat: Ekzekuto `02_CreateTables.sql`
3. Shto Të Dhënat: Ekzekuto `03_InsertData.sql`
4. Analizo të Dhënat: Ekzekuto `04_AnalyticalQueries.sql` për të parë raportet.

## 📁 Struktura e Projektit
SupportTicketingProject/
│
├── 01_CreateDatabase.sql      # Krijimi i databazës
├── 02_CreateTables.sql        # Definimi i tabelave dhe relacioneve
├── 03_InsertData.sql          # Shtimi i të dhënave shembull (Sample Data)
├── 04_AnalyticalQueries.sql   # Query analitike dhe raportuese
└── README.md                  # Dokumentimi i projektit