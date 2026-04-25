# 🔐 Secure Online Banking System

A full-stack secure banking web application built with Java Servlets, JSP, JCE Cryptography and PostgreSQL.

## 🚀 Features
- User Registration & Login with SHA-256 password hashing
- AES-256 encryption for sensitive data
- Fund transfers between accounts
- Transaction history with real-time balance updates
- ACID-compliant database transactions
- Session management & security

## 🛠️ Tech Stack
| Layer | Technology |
|---|---|
| Frontend | JSP, HTML, CSS |
| Backend | Java Servlets (Jakarta EE) |
| Security | JCE — AES Encryption, SHA-256 Hashing |
| Database | PostgreSQL + JDBC |
| Server | Apache Tomcat 10 |
| Build Tool | Maven |

## 📁 Project Structure

    src/main/java/com/banking/
    ├── model/        → User data class
    ├── dao/          → Database operations
    ├── servlet/      → Request handlers
    └── util/         → Encryption & DB connection

    src/main/webapp/
    ├── index.jsp     → Login page
    ├── register.jsp  → Register page
    ├── dashboard.jsp → User dashboard
    ├── transfer.jsp  → Fund transfer page
    └── history.jsp   → Transaction history

## 🔒 Security Implementation
- Passwords hashed with SHA-256 (irreversible)
- Sensitive data encrypted with AES-256
- SQL Injection prevented using PreparedStatements
- Session-based authentication
- ACID transactions prevent partial transfers

## ⚙️ Setup Instructions
1. Install JDK 17, PostgreSQL, Apache Tomcat 10
2. Create PostgreSQL database: `banking_db`
3. Run these tables in pgAdmin:

```sql
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE accounts (
    id SERIAL PRIMARY KEY,
    user_id INT,
    account_number VARCHAR(20) UNIQUE,
    balance DECIMAL(15,2) DEFAULT 0.00,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE transactions (
    id SERIAL PRIMARY KEY,
    sender_account VARCHAR(20),
    receiver_account VARCHAR(20),
    amount DECIMAL(15,2),
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

4. Update DB credentials in `DBConnection.java`
5. Run `mvn clean package`
6. Copy WAR file to Tomcat webapps folder
7. Start Tomcat and access at `http://localhost:8080/BankingSystem`

## 💡 What I Learned
- How Java Servlets handle HTTP requests and responses
- Implementing AES encryption and SHA-256 hashing using JCE
- Writing raw JDBC queries with PostgreSQL
- ACID transaction management to prevent data inconsistency
- Session management for secure user authentication
- Maven build and WAR deployment to Apache Tomcat

## 👨‍💻 Developer
**shankar** | Java Backend Developer  
🐙 GitHub: [shankarnakkala-17](https://github.com/shankarnakkala-17)
