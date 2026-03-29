# Plagiarism Detection System — Implementation Plan

A full-stack web application that accepts text input, compares it against stored documents using NLP-based algorithms, and highlights plagiarized content.

## Proposed Changes

### Project Structure
```
Plagiarism_Checker/
├── pom.xml
├── src/
│   └── main/
│       ├── java/
│       │   └── com/plagiarism/
│       │       ├── entity/       (User, Document, PlagiarismResult)
│       │       ├── dao/          (UserDAO, DocumentDAO, ResultDAO)
│       │       ├── service/      (AuthService, DocumentService, PlagiarismService)
│       │       ├── algorithm/    (CosineSimilarity, TFIDFCalculator, NGramMatcher)
│       │       ├── dto/          (LoginDTO, UploadDTO, ResultDTO)
│       │       ├── servlet/      (LoginServlet, RegisterServlet, ...)
│       │       ├── filter/       (AuthFilter)
│       │       └── util/         (DBConnection, PasswordUtil, SessionUtil)
│       └── webapp/
│           ├── WEB-INF/web.xml
│           ├── css/style.css
│           ├── js/main.js
│           └── pages/           (login.jsp, register.jsp, dashboard.jsp, ...)
└── sql/schema.sql
```

---

### Database Layer

#### [NEW] schema.sql
- `users` (id, username, email, password_hash, role, created_at)
- `documents` (id, user_id FK, title, content, word_count, created_at)
- `plagiarism_results` (id, source_doc_id FK, compared_doc_id FK, similarity_score, matched_sentences, algorithm_used, created_at)
- Full indexes on FKs and email

---

### Backend

#### [NEW] pom.xml
Dependencies: `javax.servlet-api`, `mysql-connector-java`, `jstl`, `bcrypt`, `json`

#### [NEW] Entity Classes
- `User.java` — maps to users table
- `Document.java` — maps to documents table
- `PlagiarismResult.java` — maps to plagiarism_results table

#### [NEW] DAO Layer
- `UserDAO.java` — CRUD for users
- `DocumentDAO.java` — save/fetch documents
- `PlagiarismResultDAO.java` — store/retrieve results

#### [NEW] Algorithm Layer
- `CosineSimilarity.java` — TF vector dot product / magnitude product
- `TFIDFCalculator.java` — term frequency × inverse document frequency
- `NGramMatcher.java` — sliding window n-gram overlap ratio
- `PlagiarismEngine.java` — orchestrates all 3 algorithms, returns weighted average

#### [NEW] Service Layer
- `AuthService.java` — register, login, BCrypt password hashing
- `DocumentService.java` — save/retrieve documents
- `PlagiarismService.java` — calls PlagiarismEngine, builds ResultDTO

#### [NEW] Servlets
| Servlet | Method | Purpose |
|---|---|---|
| `LoginServlet` | GET/POST | Show login form / authenticate |
| `RegisterServlet` | GET/POST | Show register form / create user |
| `LogoutServlet` | GET | Invalidate session |
| `DashboardServlet` | GET | Show user dashboard |
| `UploadServlet` | GET/POST | Accept text input, run check |
| `ResultServlet` | GET | Show detailed result with highlights |
| `HistoryServlet` | GET | Show user scan history |
| `AdminServlet` | GET | Admin: all users + submissions |

#### [NEW] Filter
- `AuthFilter.java` — redirects unauthenticated users to login

#### [NEW] Utilities
- `DBConnection.java` — single-instance DB connection
- `PasswordUtil.java` — BCrypt hash/verify wrappers

---

### Frontend (JSP + CSS + JS)

#### [NEW] Pages
- `login.jsp` — modern login card with validation
- `register.jsp` — registration form
- `dashboard.jsp` — stats cards + quick actions
- `upload.jsp` — textarea + file paste + submit
- `result.jsp` — similarity score gauge + highlighted diff
- `history.jsp` — paginated table of past scans
- `admin.jsp` — admin table of all users/documents

#### [NEW] Styles
- `style.css` — dark-themed responsive design with gradients, cards, highlight colors

#### [NEW] Scripts
- `main.js` — form validation, progress animation, highlight rendering

---

## Verification Plan

### Manual Testing Steps
1. **Setup**: Import `schema.sql` into MySQL, update `DBConnection.java` credentials, deploy WAR to Tomcat
2. **Register**: Navigate to `/register` → create account → confirm redirect to login
3. **Login**: Login with created account → confirm dashboard loads
4. **Upload & Check**: Paste sample text → submit → confirm similarity score appears
5. **History**: Navigate to `/history` → confirm past scans are listed
6. **Admin Panel**: Login as admin (sample data includes admin user) → navigate to `/admin` → confirm all users and documents are visible
7. **Logout**: Click logout → confirm redirect to login

### Browser Test (via subagent)
After deployment, the browser subagent will verify the UI renders and key flows work.
