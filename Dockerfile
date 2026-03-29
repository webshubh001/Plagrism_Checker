# Use the official Tomcat 10 image with Java 17 (aligns with jakarta.servlet namespace)
FROM tomcat:10.1-jdk17

# Remove default Tomcat apps (optional, for a cleaner deployment)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the compiled Maven WAR file from the target directory
# We name it ROOT.war so it deploys at the root context path (/)
COPY target/PlagiarismChecker.war /usr/local/tomcat/webapps/ROOT.war

# Expose the default Tomcat port
EXPOSE 8080

# Environment variables for database can be provided at runtime
# ENV DB_URL="jdbc:mysql://cloud-db-host:3306/plagiarism_db..."
# ENV DB_USER="username"
# ENV DB_PASSWORD="password"

# Start Tomcat
CMD ["catalina.sh", "run"]
