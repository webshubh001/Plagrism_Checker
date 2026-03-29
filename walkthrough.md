# Plagiarism Detection System — Walkthrough

## What Was Built

A complete, production-quality **Plagiarism Detection System** with Java Servlets + MySQL + JSP + Maven.

---

## Files Created

### Backend (`src/main/java/com/plagiarism/`)

| Layer | File | Purpose |
|---|---|---|
| Entity | `User.java` | Maps to `users` table |
| Entity | `Document.java` | Maps to `documents` table |
| Entity | `PlagiarismResult.java` | Maps to `plagiarism_results` table |
| DAO | `UserDAO.java` | CRUD for users |
| DAO | `DocumentDAO.java` | Save/fetch documents |
| DAO | `PlagiarismResultDAO.java` | Store/retrieve results |
| **Algorithm** | `CosineSimilarity.java` | TF vector angle similarity (35% weight) |
| **Algorithm** | `TFIDFCalculator.java` | Weighted term importance similarity (35%) |
| **Algorithm** | `NGramMatcher.java` | Jaccard n-gram phrase overlap (30%) |
| **Algorithm** | `PlagiarismEngine.java` | Orchestrates all 3 algorithms |
| Service | `AuthService.java` | Register/login with BCrypt |
| Service | `DocumentService.java` | Document queries |
| Service | `PlagiarismService.java` | Full check workflow |
| Servlet | `LoginServlet.java` | GET/POST login |
| Servlet | `RegisterServlet.java` | GET/POST registration |
| Servlet | `LogoutServlet.java` | Session invalidation |
| Servlet | `DashboardServlet.java` | User stats |
| Servlet | `UploadServlet.java` | Accept text, trigger check |
| Servlet | `ResultServlet.java` | Display results |
| Servlet | `HistoryServlet.java` | User scan history |
| Servlet | `AdminServlet.java` | Admin panel data |
| Filter | `AuthFilter.java` | Auth guard + admin control |
| Util | `DBConnection.java` | Singleton MySQL connection |
| Util | `PasswordUtil.java` | BCrypt hash/verify |

### Database (`sql/schema.sql`)
- `users` table with BCrypt password hashes, roles, indexes
- `documents` table with FK to users
- `plagiarism_results` table with FK to documents + per-algorithm scores
- Sample data: 1 admin + 2 users + 4 documents

### Frontend (`src/main/webapp/`)
| File | Purpose |
|---|---|
| `css/style.css` | Dark glassmorphism UI, responsive |
| `js/main.js` | Score animation, text highlighting, form validation |
| `WEB-INF/views/login.jsp` | Auth page with demo credentials |
| `WEB-INF/views/register.jsp` | Account creation |
| `WEB-INF/views/dashboard.jsp` | Stats + algorithm info cards |
| `WEB-INF/views/upload.jsp` | Text input + char/word counter |
| `WEB-INF/views/result.jsp` | Score gauge + highlighted matched text |
| `WEB-INF/views/history.jsp` | Paginated history table with progress bars |
| `WEB-INF/views/admin.jsp` | Full admin management panel |
| `WEB-INF/views/error.jsp` | Custom 404/500 page |

### Config
| File | Purpose |
|---|---|
| `pom.xml` | Maven deps: Servlet API, MySQL, BCrypt, JSTL, JSON |
| `WEB-INF/web.xml` | Welcome files, session timeout, error pages |
| `README.md` | Setup guide, structure, algorithms guide |

---

## Setup to Run

1. `mysql -u root -p < sql/schema.sql`
2. Update `DBConnection.java` with your MySQL password
3. `mvn clean package`
4. Copy `target/PlagiarismChecker.war` → Tomcat `/webapps/`
5. Start Tomcat → open `http://localhost:8080/PlagiarismChecker`

**Demo login:** `john@example.com` / `test123` | Admin: `admin@plagiarism.com` / `admin123`
