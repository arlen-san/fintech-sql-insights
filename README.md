# 💳 Fintech Transaction Insights - SQL Project

This project simulates the backend database of a Payment Gateway/Fintech. It demonstrates advanced SQL skills, relational data modeling, and business intelligence extraction.

## 🎯 Business Context
The objective was to create a robust environment to manage users, digital accounts, and financial transactions, solving common business pains such as:
* Identifying high-value customers.
* Detecting blocked accounts with suspicious activities.
* Generating financial reports for auditing and risk management.

## 🛠️ Tech Stack
* **Database:** PostgreSQL 17
* **Environment:** Docker & Docker Compose
* **Tooling:** DBeaver (SQL Client)

## 🚀 Key SQL Skills Demonstrated
* **Relational Modeling:** Designing tables with Primary Keys, Foreign Keys, and Constraints.
* **Complex Joins:** Utilizing `INNER JOIN` across multiple tables to connect users, accounts, and transactions.
* **Aggregation & Analytics:** Applying `SUM()`, `COUNT()`, and `GROUP BY` to generate management reports.
* **Data Integrity:** Ensuring transactions are linked to valid accounts through relational constraints.

## 📊 Sample Management Query
One of the key reports generated identifies the total approved volume sent by each user:

```sql
SELECT 
    Usuarios.nome, 
    SUM(Transacoes.valor) AS total_sent
FROM 
    Usuarios
INNER JOIN 
    Contas ON Usuarios.id = Contas.usuario_id
INNER JOIN 
    Transacoes ON Contas.id = Transacoes.conta_origem_id
WHERE 
    Transacoes.status = 'Aprovada'
GROUP BY 
    Usuarios.nome;
```

## ⚙️ How to Run
1. Ensure you have **Docker** installed.
2. Clone this repository.
3. Run `docker-compose up -d`.
4. Connect to the database using the credentials in `docker-compose.yml`.
5. Run the scripts in `setup.sql` to populate the environment.

## 💡 Learning Outcomes
Through this project, I strengthened my ability to translate complex business rules into efficient SQL queries, moving beyond basic data retrieval to actual data analysis and insights.
