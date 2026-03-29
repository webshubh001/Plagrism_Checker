# Grammarly-Style Plagiarism Features

The user wants to enhance the plagiarism checker to behave more like Grammarly's premium plagiarism tool. Currently, the system only compares documents against other documents stored in the database.

## Goal
Implement the following Grammarly-style features:
1. **Web Scanning capability**: Simulating scanning against live web pages.
2. **In-text Highlighting**: Visually highlighting the exact plagiarized sentences within the user's submitted text.
3. **Source Citation Link**: Showing the original source name/link.

## User Review Required

> [!IMPORTANT]
> **Web Scanning API Limitation**: Truly scanning "billions of web pages" requires enterprise paid APIs (like Copyleaks or Google Programmable Search). Since we are building this locally without paid keys, I will implement a **Wikipedia Search Integration**. The system will extract keywords from your text, dynamically fetch related Wikipedia articles, and run the plagiarism algorithms against them to simulate live web scanning.

## Proposed Changes

### 1. Web Scanning Integration (Backend)

We will introduce a new service to fetch external text to compare against.

#### [NEW] [WebSearchService.java](file:///d:/Plagrism_Checker/src/main/java/com/plagiarism/service/WebSearchService.java)
- A new class that extracts key phrases from the submitted text.
- Calls the public Wikipedia API (`en.wikipedia.org/w/api.php`) to fetch live article snippets matching the keywords.
- Returns these snippets as temporary `Document` objects.

#### [MODIFY] [PlagiarismService.java](file:///d:/Plagrism_Checker/src/main/java/com/plagiarism/service/PlagiarismService.java)
- Update `checkDocument()` to first call `WebSearchService.java`.
- Any external fetched articles will be quickly saved to the `documents` table (acting as a cache) with a special "[WEB]" identifier in the title.
- The system will then compare the submitted text against both internal DB documents AND the newly fetched Web documents.

### 2. In-Text Highlighting (Frontend)

Currently, matched sentences are shown in a separate box. We need to highlight them directly in the text body.

#### [MODIFY] [result.jsp](file:///d:/Plagrism_Checker/src/main/webapp/WEB-INF/views/result.jsp)
- Add a JavaScript function that takes the `matchedSentences` JSON array and uses string replacement/Regex to wrap the matches inside the actual uploaded document text with a `<mark class="plagiarism-highlight">` HTML tag.
- Update the CSS to give the highlight a light red/orange background, similar to Grammarly.
- Add an interactive clicking feature: Clicking a highlighted sentence will reveal the name/link of the original document.

### 3. Source Citation Links

#### [MODIFY] [style.css](file:///d:/Plagrism_Checker/src/main/webapp/css/style.css)
- Add new styles for `.plagiarism-highlight`, tooltip styling, and web-link display.

#### [MODIFY] [result.jsp](file:///d:/Plagrism_Checker/src/main/webapp/WEB-INF/views/result.jsp)
- If the compared document title contains the `[WEB]` flag, generate a clickable HTML link directly to the source (e.g., the Wikipedia article) so the user can easily cite or rewrite it.

## Open Questions
- Is using the Wikipedia integration suitable to simulate the "Web Scan" capability for now, since it requires no paid API keys?

## Verification Plan
1. Submit a paragraph directly copy-pasted from a popular Wikipedia article (e.g., "Machine Learning" or "Artificial Intelligence").
2. The system should fetch the live Wikipedia article, detect the heavy match, and visually highlight the copied text in red while providing the link to the original article.
