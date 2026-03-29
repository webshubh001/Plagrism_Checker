# Hosting Plagiarism Checker Online

To host your Java Servlet and MySQL application online directly from GitHub, we need to transition it from a local-only setup to a cloud-ready setup. Standard website hosts (like GitHub Pages) only support static files (HTML/CSS/JS) and cannot run Java or MySQL.

Therefore, we will configure the app so it can be deployed on a Platform-as-a-Service (PaaS) like **Railway** or **Render**, which provide free or low-cost tiers for hosting web apps and databases.

## Proposed Changes

### 1. Database Configuration Updates
Hardcoding your local database credentials (`root` and `SHUBsql@001`) in the code is insecure and won't work in the cloud. We need to update the application to read credentials from **Environment Variables** when deployed, while still falling back to your local credentials when you are developing on your own computer.

#### [MODIFY] [DBConnection.java](file:///d:/Plagrism_Checker/src/main/java/com/plagiarism/util/DBConnection.java)
- Update the class to check for standard environment variables (e.g., `DB_URL`, `DB_USER`, `DB_PASSWORD`).
- Fall back to the current `localhost` values if the environment variables are not found.

### 2. Containerization for Cloud Hosting
Modern cloud hosting platforms use Docker to run applications. We will create a `Dockerfile` that automatically packages your compiled Java application into an Apache Tomcat server container.

#### [NEW] [Dockerfile](file:///d:/Plagrism_Checker/Dockerfile)
- Use a base image with Tomcat (e.g., `tomcat:10.1-jdk17`).
- Copy your compiled `.war` file from the `target/` directory into the Tomcat `webapps/` directory.
- Expose port 8080.

### 3. Version Control Cleanup
We should ensure that unnecessary files (like compiled classes, binaries, and local IDE settings) are not pushed to GitHub.

#### [NEW] [.gitignore](file:///d:/Plagrism_Checker/.gitignore)
- Ignore `target/` directory, `.settings/`, `.project`, `.classpath`, and OS-specific files.

## User Review Required

> [!IMPORTANT]
> To successfully host this online, you will need to create accounts on third-party services. The general process looks like this:
> 1. We will push this updated code to your **GitHub** repository.
> 2. You will need to spin up a **MySQL Database** on the cloud (e.g., using Aiven, Railway, or Clever-Cloud).
> 3. You will connect your GitHub repository to a hosting platform like **Render** or **Railway**. 
> 4. You will input the cloud database credentials into the hosting platform as Environment Variables.

Does this approach sound good to you? Once you approve this plan, I'll write the necessary code changes. Afterwards, I can guide you step-by-step through the process of pushing to GitHub and setting up the cloud hosting.
