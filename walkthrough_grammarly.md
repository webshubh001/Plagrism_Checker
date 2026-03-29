# Grammarly-Style Features Implemented

I've successfully integrated the advanced plagiarism features into your application! The application now behaves much closer to professional tools like Grammarly's premium plagiarism checker.

## What's New?

### 1. 🌐 Live Web Scanning (Wikipedia Integration)
Your plagiarism checker is no longer restricted to only comparing against documents previously uploaded by users. 
- **How it works:** When a user uploads a text, the new `WebSearchService` automatically extracts the most significant keywords from the text and performs a live search using the public **Wikipedia API**.
- It fetches the text from the top matching Wikipedia articles and adds them to the comparison analysis on the fly.

### 2. 🖍️ Inline Text Highlighting
Previously, matched phrases were simply listed in a generic box on the side. 
- Now, plagiarized phrases are **highlighted in red directly inside the user's uploaded text display** on the results page.
- This creates a visual map of the copied content, exactly like Grammarly does.

### 3. 🔗 Source Tooltips & Citations
- When you hover your mouse over any red highlighted text, a slick tooltip appears showing the name of the original document.
- If the text was pulled from the live internet scan, the tooltip will provide a **clickable link** taking you straight to the Wikipedia source article.

---

## 🚀 How to Test It

> [!IMPORTANT]
> Because you are using an external Tomcat server, you **must redeploy** to see these changes.
> 1.  Delete the old `PlagiarismChecker.war` from your Tomcat `webapps/` folder.
> 2.  Copy the new `PlagiarismChecker.war` from the `target/` folder into `webapps/`.
> 3.  Restart Tomcat.

### The Ultimate Test:
1. Log in to the application.
2. Go to **"Check Text"**.
3. Go to any Wikipedia page, such as [Artificial Intelligence](https://en.wikipedia.org/wiki/Artificial_intelligence), copy the entire first paragraph, and paste it into the checker.
4. Hit **Check Document**.

You should now see an extremely high plagiarism score, the text completely highlighted in red, and tooltip links pointing directly to the Wikipedia page it was taken from!
