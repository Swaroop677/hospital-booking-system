# ============================================= #
#  Dockerfile for Hospital Booking System        #
#  Deploys the WAR file on Apache Tomcat 10.1    #
# ============================================= #

# Stage 1: Build the project with Maven
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -q -DskipTests

# Stage 2: Run on Tomcat
FROM tomcat:10.1-jdk17-temurin

# Remove default Tomcat apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the WAR file as ROOT.war so the app runs at "/" instead of "/hospital-booking/"
COPY --from=build /app/target/hospital-booking.war /usr/local/tomcat/webapps/ROOT.war

# Expose the port (Render uses the PORT env variable)
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
