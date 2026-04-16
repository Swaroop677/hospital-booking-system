<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="About Us"/>
</jsp:include>

<!-- Page Banner -->
<section class="page-banner">
    <div class="container">
        <h1 class="page-title">About Us</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb justify-content-center">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="breadcrumb-item active">About Us</li>
            </ol>
        </nav>
    </div>
</section>

<!-- About Content -->
<section class="section-padding">
    <div class="container">
        <div class="row align-items-center g-5">
            <div class="col-lg-6">
                <div class="about-image-grid">
                    <div class="about-visual-card avc-main">
                        <i class="bi bi-hospital"></i>
                        <h3>MedCare Hospital</h3>
                        <p>Est. 2015</p>
                    </div>
                    <div class="about-stat-card asc-1">
                        <h4>10+</h4>
                        <p>Years</p>
                    </div>
                    <div class="about-stat-card asc-2">
                        <h4>13+</h4>
                        <p>Doctors</p>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <span class="section-badge">Who We Are</span>
                <h2 class="section-title">Dedicated to Your Health & Well-being</h2>
                <p class="text-muted mb-4">
                    MedCare Hospital has been serving the community since 2015 with a commitment
                    to providing comprehensive healthcare services. Our state-of-the-art facility
                    combines modern medical technology with compassionate patient care.
                </p>
                <p class="text-muted mb-4">
                    With a team of over 13 experienced specialists across 8 departments, we offer
                    a wide range of medical services. From routine check-ups to specialized treatments,
                    our doctors are dedicated to ensuring the best possible outcomes for every patient.
                </p>
                <div class="row g-3 mb-4">
                    <div class="col-6">
                        <div class="about-feature">
                            <i class="bi bi-check-circle-fill text-primary"></i>
                            <span>Qualified Doctors</span>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="about-feature">
                            <i class="bi bi-check-circle-fill text-primary"></i>
                            <span>Modern Equipment</span>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="about-feature">
                            <i class="bi bi-check-circle-fill text-primary"></i>
                            <span>24/7 Emergency</span>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="about-feature">
                            <i class="bi bi-check-circle-fill text-primary"></i>
                            <span>Online Booking</span>
                        </div>
                    </div>
                </div>
                <a href="${pageContext.request.contextPath}/doctors" class="btn btn-primary">
                    <i class="bi bi-people me-2"></i>Meet Our Doctors
                </a>
            </div>
        </div>
    </div>
</section>

<!-- Mission, Vision, Values -->
<section class="section-padding bg-light">
    <div class="container">
        <div class="section-header text-center">
            <span class="section-badge">Our Foundation</span>
            <h2 class="section-title">Mission, Vision & Values</h2>
        </div>
        <div class="row g-4">
            <div class="col-lg-4">
                <div class="mvv-card">
                    <div class="mvv-icon">
                        <i class="bi bi-bullseye"></i>
                    </div>
                    <h4>Our Mission</h4>
                    <p>
                        To provide accessible, high-quality healthcare services to every individual
                        in our community, regardless of their background. We strive to heal with
                        compassion and treat with respect.
                    </p>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="mvv-card">
                    <div class="mvv-icon">
                        <i class="bi bi-eye"></i>
                    </div>
                    <h4>Our Vision</h4>
                    <p>
                        To become the most trusted healthcare institution in the region, known for
                        clinical excellence, innovative treatments, and patient-centered care that
                        sets new standards in medicine.
                    </p>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="mvv-card">
                    <div class="mvv-icon">
                        <i class="bi bi-heart"></i>
                    </div>
                    <h4>Our Values</h4>
                    <p>
                        Integrity, compassion, excellence, and teamwork form the cornerstone of
                        everything we do. We believe in treating every patient as family and
                        going the extra mile for their well-being.
                    </p>
                </div>
            </div>
        </div>
    </div>
</section>

<jsp:include page="footer.jsp"/>
