# 🏥 MedCare Hospital - Appointment Booking System

A Java Web Application for booking hospital appointments, built using **Servlets, JSP, and Bootstrap 5**.  
Designed as a college project — clean, professional, and easy to understand.

---

## 📋 Tech Stack

| Layer       | Technology                          |
|-------------|-------------------------------------|
| Backend     | Java 17, Jakarta Servlets, JSP      |
| Frontend    | HTML5, CSS3, Bootstrap 5.3, JS      |
| Build       | Apache Maven                        |
| Server      | Apache Tomcat 10.1+                 |
| Data        | In-memory (no database required)    |

---

## 📂 Project Structure

```
JavaProject/
├── pom.xml                              # Maven build file
└── src/main/
    ├── java/com/hospital/
    │   ├── model/                       # Data classes (POJO)
    │   │   ├── Doctor.java
    │   │   ├── Patient.java
    │   │   ├── Appointment.java
    │   │   └── Department.java
    │   ├── data/
    │   │   └── HospitalData.java        # Sample data + in-memory storage
    │   └── servlet/                     # Controllers (handle HTTP requests)
    │       ├── HomeServlet.java
    │       ├── DoctorServlet.java
    │       ├── BookingServlet.java
    │       ├── ConfirmationServlet.java
    │       ├── PatientServlet.java
    │       ├── AdminServlet.java
    │       ├── ContactServlet.java
    │       └── AboutServlet.java
    └── webapp/
        ├── WEB-INF/
        │   ├── web.xml                  # Deployment descriptor
        │   └── jsp/                     # View templates (10 JSP pages)
        │       ├── header.jsp           # Common navigation bar
        │       ├── footer.jsp           # Common footer
        │       ├── home.jsp             # Home page
        │       ├── about.jsp            # About Us
        │       ├── doctors.jsp          # Doctor listing
        │       ├── booking.jsp          # Appointment booking form
        │       ├── confirmation.jsp     # Booking confirmation
        │       ├── patient.jsp          # Patient registration
        │       ├── admin.jsp            # Admin dashboard
        │       └── contact.jsp          # Contact Us
        ├── css/style.css                # Custom hospital theme
        ├── js/main.js                   # Client-side interactivity
        └── index.jsp                    # Entry point (redirects to /home)
```

---

## 🚀 How to Run

### Prerequisites
- **Java 17+** installed ([Download](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html))
- **Apache Tomcat 10.1+** installed ([Download](https://tomcat.apache.org/download-10.cgi))
- **Apache Maven** installed (or use IntelliJ IDEA which bundles it)

### Option 1: Using Maven Command Line

```bash
# Step 1: Navigate to the project directory
cd JavaProject

# Step 2: Build the WAR file
mvn clean package

# Step 3: Copy the WAR to Tomcat's webapps folder
cp target/hospital-booking.war /path/to/tomcat/webapps/

# Step 4: Start Tomcat
/path/to/tomcat/bin/startup.sh    # macOS/Linux
/path/to/tomcat/bin/startup.bat   # Windows

# Step 5: Open in browser
# http://localhost:8080/hospital-booking/
```

### Option 2: Using IntelliJ IDEA (Recommended for Students)

1. Open IntelliJ IDEA → **File → Open** → Select the `JavaProject` folder
2. IntelliJ will detect the Maven project and import it automatically
3. Go to **Run → Edit Configurations → Add (+) → Tomcat Server → Local**
4. Set the Tomcat home directory
5. In the **Deployment** tab, click **+** → **Artifact** → Select `hospital-booking:war exploded`
6. Set **Application context** to `/hospital-booking`
7. Click **Run** ▶️
8. Browser opens automatically at `http://localhost:8080/hospital-booking/`

---

## 📄 Pages Overview

| # | Page                | URL                | Description                          |
|---|---------------------|--------------------|--------------------------------------|
| 1 | Home                | `/home`            | Hero section, departments, features  |
| 2 | About Us            | `/about`           | Hospital info, mission & values      |
| 3 | Doctors             | `/doctors`         | Doctor list with department filter   |
| 4 | Book Appointment    | `/booking`         | Multi-step booking form              |
| 5 | Confirmation        | `/confirmation`    | Booking success with details         |
| 6 | Patient Registration| `/patient`         | Register patient before booking      |
| 7 | Admin Dashboard     | `/admin`           | View all booked appointments         |
| 8 | Contact Us          | `/contact`         | Contact form and hospital info       |

---

## ✨ Features

- ✅ **Doctor Listing** with department-wise filtering
- ✅ **Appointment Booking** with date, time, and doctor selection
- ✅ **Dynamic Doctor Filter** — selecting department auto-filters doctors
- ✅ **Patient Registration** — saves to session, auto-fills booking form
- ✅ **Booking Confirmation** with printable appointment summary
- ✅ **Admin Dashboard** with searchable appointments table
- ✅ **Form Validation** — both client-side and server-side
- ✅ **Responsive Design** — works on mobile, tablet, and desktop
- ✅ **Modern UI** — Bootstrap 5 with custom hospital theme
- ✅ **No Database Required** — all data stored in memory

---

## 🏗️ Architecture (MVC Pattern)

```
User Request → Servlet (Controller) → Java Model → JSP (View) → HTML Response
                    ↕
              HospitalData (Data Layer)
```

- **Model**: `Doctor.java`, `Patient.java`, `Appointment.java`, `Department.java`
- **View**: JSP pages in `WEB-INF/jsp/`
- **Controller**: Servlet classes handle requests and forward to JSP

---

## 📝 File Explanations

### Model Classes (`com.hospital.model`)
Simple Java POJOs with fields, constructors, getters, and setters.

### Data Layer (`com.hospital.data`)
- `HospitalData.java` — Contains hardcoded sample data for 13 doctors, 8 departments, and 15 time slots. Appointments are stored in an `ArrayList` in memory.

### Servlets (`com.hospital.servlet`)
Each servlet handles one page:
- **GET** requests load data and forward to JSP
- **POST** requests process forms and redirect

### JSP Views (`WEB-INF/jsp/`)
- `header.jsp` and `footer.jsp` are included in every page for consistent layout
- JSTL tags (`<c:forEach>`, `<c:if>`) are used for dynamic content

---

## 👤 Author

College Project — Hospital Appointment Booking System  
Built with Java Servlets + JSP + Bootstrap 5
