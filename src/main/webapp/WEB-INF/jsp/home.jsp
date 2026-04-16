<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%-- Include common header with navigation --%>
<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Home - Quality Healthcare"/>
</jsp:include>

<!-- ============================================= -->
<!--               HERO SECTION                    -->
<!-- ============================================= -->
<section class="hero-section">
    <div class="hero-overlay"></div>
    <div class="container position-relative">
        <div class="row align-items-center min-vh-75">
            <div class="col-lg-7">
                <div class="hero-content">
                    <span class="hero-badge">
                        <i class="bi bi-shield-check me-1"></i> Trusted Healthcare Partner
                    </span>
                    <h1 class="hero-title">
                        Your Health,<br>
                        <span class="text-gradient">Our Priority</span>
                    </h1>
                    <p class="hero-text">
                        Experience world-class healthcare with our team of expert doctors.
                        Book appointments easily and get the care you deserve, all in one place.
                    </p>
                    <div class="hero-buttons">
                        <a href="${pageContext.request.contextPath}/booking" class="btn btn-primary btn-lg me-3">
                            <i class="bi bi-calendar-check me-2"></i>Book Appointment
                        </a>
                        <a href="${pageContext.request.contextPath}/doctors" class="btn btn-outline-light btn-lg">
                            <i class="bi bi-people me-2"></i>View Doctors
                        </a>
                    </div>
                    <div class="hero-stats mt-4">
                        <div class="stat-item">
                            <span class="stat-number">${departmentCount}</span>
                            <span class="stat-label">Departments</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-number">${doctorCount}+</span>
                            <span class="stat-label">Expert Doctors</span>
                        </div>
                        <div class="stat-item">
                            <span class="stat-number">10K+</span>
                            <span class="stat-label">Patients Served</span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-5 d-none d-lg-block">
                <div class="hero-image-wrapper">
                    <div class="hero-card card-1">
                        <i class="bi bi-heart-pulse"></i>
                        <span>24/7 Emergency</span>
                    </div>
                    <div class="hero-card card-2">
                        <i class="bi bi-calendar-check"></i>
                        <span>Easy Booking</span>
                    </div>
                    <div class="hero-card card-3">
                        <i class="bi bi-award"></i>
                        <span>Expert Care</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ============================================= -->
<!--          QUICK FEATURE CARDS                  -->
<!-- ============================================= -->
<section class="features-section">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-3 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon bg-primary-soft">
                        <i class="bi bi-calendar2-check"></i>
                    </div>
                    <h5>Easy Booking</h5>
                    <p>Book appointments online with just a few clicks. Choose your doctor and time.</p>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon bg-success-soft">
                        <i class="bi bi-people"></i>
                    </div>
                    <h5>Expert Doctors</h5>
                    <p>Our team of ${doctorCount}+ qualified specialists ensures the best medical care.</p>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon bg-info-soft">
                        <i class="bi bi-clock-history"></i>
                    </div>
                    <h5>Flexible Hours</h5>
                    <p>Multiple time slots available throughout the day for your convenience.</p>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="feature-card">
                    <div class="feature-icon bg-warning-soft">
                        <i class="bi bi-shield-check"></i>
                    </div>
                    <h5>Trusted Care</h5>
                    <p>Quality healthcare with patient safety as our top priority.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ============================================= -->
<!--            DEPARTMENTS SECTION                -->
<!-- ============================================= -->
<section class="departments-section" id="departments">
    <div class="container">
        <div class="section-header text-center">
            <span class="section-badge">Our Specializations</span>
            <h2 class="section-title">Medical Departments</h2>
            <p class="section-subtitle">
                We offer comprehensive healthcare services across ${departmentCount} specialized departments
            </p>
        </div>

        <div class="row g-4">
            <c:forEach var="dept" items="${departments}">
                <div class="col-lg-3 col-md-4 col-sm-6">
                    <div class="department-card">
                        <div class="dept-icon">
                            <i class="bi ${dept.icon}"></i>
                        </div>
                        <h5 class="dept-name">${dept.name}</h5>
                        <p class="dept-desc">${dept.description}</p>
                        <a href="${pageContext.request.contextPath}/doctors?dept=${dept.name}" class="dept-link">
                            View Doctors <i class="bi bi-arrow-right"></i>
                        </a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<!-- ============================================= -->
<!--          WHY CHOOSE US SECTION                -->
<!-- ============================================= -->
<section class="why-us-section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6">
                <div class="section-header">
                    <span class="section-badge">Why MedCare</span>
                    <h2 class="section-title">Why Choose Our Hospital?</h2>
                    <p class="section-subtitle">
                        We combine modern technology with compassionate care to deliver
                        the best medical experience.
                    </p>
                </div>
                <div class="why-us-list">
                    <div class="why-item">
                        <div class="why-icon"><i class="bi bi-check-circle-fill"></i></div>
                        <div>
                            <h6>Experienced Specialists</h6>
                            <p>Our doctors have extensive experience and are leaders in their fields.</p>
                        </div>
                    </div>
                    <div class="why-item">
                        <div class="why-icon"><i class="bi bi-check-circle-fill"></i></div>
                        <div>
                            <h6>Modern Facilities</h6>
                            <p>State-of-the-art equipment and comfortable treatment spaces.</p>
                        </div>
                    </div>
                    <div class="why-item">
                        <div class="why-icon"><i class="bi bi-check-circle-fill"></i></div>
                        <div>
                            <h6>Patient-First Approach</h6>
                            <p>Every decision we make is centered around patient well-being.</p>
                        </div>
                    </div>
                    <div class="why-item">
                        <div class="why-icon"><i class="bi bi-check-circle-fill"></i></div>
                        <div>
                            <h6>Online Appointment System</h6>
                            <p>Book appointments anytime from the comfort of your home.</p>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="why-us-visual">
                    <div class="visual-card vc-1">
                        <i class="bi bi-hospital"></i>
                        <h4>10+</h4>
                        <p>Years of Service</p>
                    </div>
                    <div class="visual-card vc-2">
                        <i class="bi bi-emoji-smile"></i>
                        <h4>10,000+</h4>
                        <p>Happy Patients</p>
                    </div>
                    <div class="visual-card vc-3">
                        <i class="bi bi-trophy"></i>
                        <h4>15+</h4>
                        <p>Awards Won</p>
                    </div>
                    <div class="visual-card vc-4">
                        <i class="bi bi-clock"></i>
                        <h4>24/7</h4>
                        <p>Emergency Care</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ============================================= -->
<!--          CALL TO ACTION SECTION               -->
<!-- ============================================= -->
<section class="cta-section">
    <div class="container">
        <div class="cta-card">
            <div class="row align-items-center">
                <div class="col-lg-8">
                    <h3>Ready to Book Your Appointment?</h3>
                    <p>Choose from our expert doctors and pick a convenient time slot. It only takes a minute!</p>
                </div>
                <div class="col-lg-4 text-lg-end">
                    <a href="${pageContext.request.contextPath}/booking" class="btn btn-light btn-lg">
                        <i class="bi bi-calendar-check me-2"></i>Book Now
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>

<%-- Include common footer --%>
<jsp:include page="footer.jsp"/>
