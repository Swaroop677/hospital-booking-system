<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Contact Us"/>
</jsp:include>

<!-- Page Banner -->
<section class="page-banner">
    <div class="container">
        <h1 class="page-title">Contact Us</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb justify-content-center">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="breadcrumb-item active">Contact</li>
            </ol>
        </nav>
    </div>
</section>

<!-- Contact Content -->
<section class="section-padding">
    <div class="container">
        <div class="row g-5">
            <!-- Contact Info Cards -->
            <div class="col-lg-5">
                <span class="section-badge">Get in Touch</span>
                <h2 class="section-title">We'd Love to Hear From You</h2>
                <p class="text-muted mb-4">
                    Have questions about our services or need assistance booking an appointment?
                    Reach out to us using any of the methods below.
                </p>

                <div class="contact-info-cards">
                    <div class="contact-info-card">
                        <div class="contact-icon">
                            <i class="bi bi-geo-alt-fill"></i>
                        </div>
                        <div>
                            <h6>Visit Us</h6>
                            <p>123 Healthcare Avenue,<br>Mumbai, Maharashtra 400001</p>
                        </div>
                    </div>
                    <div class="contact-info-card">
                        <div class="contact-icon">
                            <i class="bi bi-telephone-fill"></i>
                        </div>
                        <div>
                            <h6>Call Us</h6>
                            <p>+91 98765 43210<br>+91 11234 56789</p>
                        </div>
                    </div>
                    <div class="contact-info-card">
                        <div class="contact-icon">
                            <i class="bi bi-envelope-fill"></i>
                        </div>
                        <div>
                            <h6>Email Us</h6>
                            <p>info@medcarehospital.com<br>appointments@medcare.com</p>
                        </div>
                    </div>
                    <div class="contact-info-card">
                        <div class="contact-icon">
                            <i class="bi bi-clock-fill"></i>
                        </div>
                        <div>
                            <h6>Working Hours</h6>
                            <p>Mon - Sat: 8:00 AM - 8:00 PM<br>Sun: Emergency Only</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Contact Form -->
            <div class="col-lg-7">
                <!-- Success Message -->
                <c:if test="${not empty successMessage}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle me-2"></i>${successMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Error Message -->
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle me-2"></i>${errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <div class="contact-form-card">
                    <h4 class="mb-4"><i class="bi bi-send me-2"></i>Send Us a Message</h4>
                    <form action="${pageContext.request.contextPath}/contact" method="POST"
                          id="contactForm" novalidate>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="contactName" class="form-label">Your Name *</label>
                                <input type="text" class="form-control" id="contactName"
                                       name="name" placeholder="Enter your name" required>
                                <div class="invalid-feedback">Please enter your name.</div>
                            </div>
                            <div class="col-md-6">
                                <label for="contactEmail" class="form-label">Email Address *</label>
                                <input type="email" class="form-control" id="contactEmail"
                                       name="email" placeholder="Enter your email" required>
                                <div class="invalid-feedback">Please enter a valid email.</div>
                            </div>
                            <div class="col-12">
                                <label for="contactSubject" class="form-label">Subject</label>
                                <input type="text" class="form-control" id="contactSubject"
                                       name="subject" placeholder="Message subject">
                            </div>
                            <div class="col-12">
                                <label for="contactMessage" class="form-label">Message *</label>
                                <textarea class="form-control" id="contactMessage" name="message"
                                          rows="5" placeholder="Write your message here..." required></textarea>
                                <div class="invalid-feedback">Please enter your message.</div>
                            </div>
                            <div class="col-12">
                                <button type="submit" class="btn btn-primary btn-lg">
                                    <i class="bi bi-send me-2"></i>Send Message
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

<jsp:include page="footer.jsp"/>
