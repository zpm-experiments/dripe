FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY src/Main.java /app/Main.java
RUN wget -O /app/postgresql.jar https://jdbc.postgresql.org/download/postgresql-42.7.3.jar
RUN javac -cp /app/postgresql.jar Main.java
RUN jar cfe app.jar Main Main.class
CMD ["java", "-cp", "app.jar:/app/postgresql.jar", "Main"]