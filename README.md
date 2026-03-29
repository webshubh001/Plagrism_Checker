# Plagiarism Detection System 🔍

A full-stack plagiarism detection web application built with **Java Servlets**, **MySQL**, **JSP**, and **Maven**.

---

## 📋 Features

| Feature | Description |
|---|---|
| 🔐 Authentication | Register, login, logout with BCrypt password hashing |
| 📄 Text Upload | Paste any text to check for plagiarism |
| 🧠 3 Algorithms | Cosine Similarity + TF-IDF + N-Gram comparison |
| 📊 Visual Results | Score gauge, highlighted matched sentences, per-algorithm scores |
| 📋 History | Track all past scans per user |
| ⚙️ Admin Panel | View all users, documents, and system-wide results |

---

## 🛠️ Prerequisites

| Software | Minimum Version | Download |
|---|---|---|
| JDK | 11+ | [adoptium.net](https://adoptium.net) |
| Maven | 3.8+ | [maven.apache.org](https://maven.apache.org) |
| MySQL | 8.0+ | [mysql.com](https://mysql.com) |
| Apache Tomcat | 9.0+ | [tomcat.apache.org](https://tomcat.apache.org) |

---

## 🚀 Setup Instructions

### Step 1 — Database Setup

Open MySQL CLI or Workbench and run the schema script:

```bash
mysql -u root -p < sql/schema.sql
```

This will:
- Create `plagiarism_db` database
- Create `users`, `documents`, and `plagiarism_results` tables (with FK + indexes)
- Insert sample test data (admin + 2 regular users + 4 sample documents)

---

### Step 2 — Configure Database Connection

Edit `src/main/java/com/plagiarism/util/DBConnection.java`:

```java
private static final String DB_URL      = "jdbc:mysql://localhost:3306/plagiarism_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String DB_USER     = "root";
private static final String DB_PASSWORD = "YOUR_PASSWORD_HERE";   // ← Change this
```

---

### Step 3 — Build the Project

From the project root directory (`Plagrism_Checker/`):

```bash
mvn clean package
```

This generates `target/PlagiarismChecker.war`.

---

### Step 4 — Deploy to Tomcat

1. Copy `target/PlagiarismChecker.war` to Tomcat's `webapps/` directory
2. Start Tomcat:
   ```bash
   # Windows
   catalina.bat start

   # Linux/macOS
   catalina.sh start
   ```
3. Open your browser: **http://localhost:8080/PlagiarismChecker**

---

## 🔑 Default Login Credentials

| Account | Email | Password | Role |
|---|---|---|---|
| Admin | `admin@plagiarism.com` | `admin123` | ADMIN |
| User 1 | `john@example.com` | `test123` | USER |
| User 2 | `jane@example.com` | `test123` | USER |

> ⚠️ **Change the admin password** after first login in a production environment.

---

## 📁 Project Structure

```
Plagrism_Checker/
├── pom.xml                              # Maven build file
├── sql/
│   └── schema.sql                       # Database schema + sample data
└── src/main/
    ├── java/com/plagiarism/
    │   ├── entity/                      # JPA-like entity classes
    │   │   ├── User.java
    │   │   ├── Document.java
    │   │   └── PlagiarismResult.java
    │   ├── dao/                         # Database access layer
    │   │   ├── UserDAO.java
    │   │   ├── DocumentDAO.java
    │   │   └── PlagiarismResultDAO.java
    │   ├── service/                     # Business logic
    │   │   ├── AuthService.java
    │   │   ├── DocumentService.java
    │   │   └── PlagiarismService.java
    │   ├── algorithm/                   # Detection algorithms
    │   │   ├── CosineSimilarity.java    # Bag-of-words vector similarity
    │   │   ├── TFIDFCalculator.java     # Term frequency × inverse doc freq
    │   │   ├── NGramMatcher.java        # Jaccard similarity on n-grams
    │   │   └── PlagiarismEngine.java    # Orchestrates all 3 algorithms
    │   ├── servlet/                     # HTTP controllers
    │   │   ├── LoginServlet.java
    │   │   ├── RegisterServlet.java
    │   │   ├── LogoutServlet.java
    │   │   ├── DashboardServlet.java
    │   │   ├── UploadServlet.java
    │   │   ├── ResultServlet.java
    │   │   ├── HistoryServlet.java
    │   │   └── AdminServlet.java
    │   ├── filter/
    │   │   └── AuthFilter.java          # Session-based auth guard
    │   └── util/
    │       ├── DBConnection.java        # Singleton DB connection
    │       └── PasswordUtil.java        # BCrypt hashing wrapper
    └── webapp/
        ├── index.jsp                    # Root redirect
        ├── css/style.css                # Dark-themed responsive UI
        ├── js/main.js                   # Score animation, highlighting
        └── WEB-INF/
            ├── web.xml
            └── views/
                ├── login.jsp
                ├── register.jsp
                ├── dashboard.jsp
                ├── upload.jsp
                ├── result.jsp
                ├── history.jsp
                ├── admin.jsp
                └── error.jsp
```

---

## 🧠 Algorithm Explanation

### 1. Cosine Similarity (Weight: 35%)
Converts both documents into term-frequency vectors (one dimension per unique word),
then computes the cosine of the angle between them.
- Score = 0: completely different
- Score = 1 (100%): identical

### 2. TF-IDF Similarity (Weight: 35%)
Like Cosine Similarity, but weights terms by importance:
- **TF** (Term Frequency): How often a word appears in the document
- **IDF** (Inverse Document Frequency): Rare words get higher weight; common words get lower weight

This gives more accurate results because "the", "is", "a" have very low weight.

### 3. N-Gram Matching (Weight: 30%)
Compares sequences of consecutive words (phrases) using Jaccard similarity:
```
Jaccard(A, B) = |A ∩ B| / |A ∪ B|
```
Uses unigrams (weight 25%), bigrams (40%), and trigrams (35%).
Detects copied phrases even when word order is slightly changed.

### Final Score
```
Overall = Cosine×0.35 + TFIDF×0.35 + NGram×0.30
```

| Score Range | Level | Meaning |
|---|---|---|
| ≥ 75% | 🔴 HIGH | Strong plagiarism likely |
| 40–75% | 🟡 MEDIUM | Significant similarity |
| 15–40% | 🟢 LOW | Some overlap |
| < 15% | ✅ NONE | Largely original |

---

## 🔒 Security Features

- BCrypt password hashing (work factor 10)
- Session-based authentication with 30-minute timeout
- AuthFilter for route protection
- Admin-only routes enforced server-side
- SQL injection prevention via PreparedStatements
- Generic error messages for login (prevents email enumeration)

---

## 🐛 Troubleshooting

| Issue | Solution |
|---|---|
| `Connection refused` | Check MySQL is running on port 3306; verify credentials in `DBConnection.java` |
| `ClassNotFoundException: com.mysql.cj.jdbc.Driver` | Ensure `mysql-connector-java` JAR is in Maven dependencies |
| `404 Not Found` | Verify WAR was deployed to Tomcat `webapps/` and Tomcat is running |
| `500 Internal Server Error` | Check Tomcat `logs/catalina.out` for full stack trace |
| BCrypt hash mismatch | Re-import `schema.sql`; sample hash is pre-generated for the given passwords |
