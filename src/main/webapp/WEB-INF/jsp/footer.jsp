<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    </main>

    <!-- ============================================= -->
    <!--                  FOOTER                       -->
    <!-- ============================================= -->
    <footer class="site-footer">
        <div class="container">
            <div class="row g-4">
                <!-- Hospital Info -->
                <div class="col-lg-4 col-md-6">
                    <div class="footer-brand d-flex align-items-center mb-3">
                        <div class="brand-icon me-2">
                            <i class="bi bi-hospital"></i>
                        </div>
                        <div>
                            <h5 class="mb-0">MedCare Hospital</h5>
                        </div>
                    </div>
                    <p class="footer-desc">
                        Providing quality healthcare services with compassion and excellence.
                        Your health is our priority.
                    </p>
                    <div class="social-links">
                        <a href="#" class="social-link"><i class="bi bi-facebook"></i></a>
                        <a href="#" class="social-link"><i class="bi bi-twitter-x"></i></a>
                        <a href="#" class="social-link"><i class="bi bi-instagram"></i></a>
                        <a href="#" class="social-link"><i class="bi bi-linkedin"></i></a>
                    </div>
                </div>

                <!-- Quick Links -->
                <div class="col-lg-2 col-md-6">
                    <h6 class="footer-heading">Quick Links</h6>
                    <ul class="footer-links">
                        <li><a href="${pageContext.request.contextPath}/home">Home</a></li>
                        <li><a href="${pageContext.request.contextPath}/about">About Us</a></li>
                        <li><a href="${pageContext.request.contextPath}/doctors">Our Doctors</a></li>
                        <li><a href="${pageContext.request.contextPath}/booking">Book Appointment</a></li>
                        <li><a href="${pageContext.request.contextPath}/contact">Contact Us</a></li>
                    </ul>
                </div>

                <!-- Departments -->
                <div class="col-lg-3 col-md-6">
                    <h6 class="footer-heading">Departments</h6>
                    <ul class="footer-links">
                        <li><a href="${pageContext.request.contextPath}/doctors?dept=Cardiology">Cardiology</a></li>
                        <li><a href="${pageContext.request.contextPath}/doctors?dept=Neurology">Neurology</a></li>
                        <li><a href="${pageContext.request.contextPath}/doctors?dept=Orthopedics">Orthopedics</a></li>
                        <li><a href="${pageContext.request.contextPath}/doctors?dept=Pediatrics">Pediatrics</a></li>
                        <li><a href="${pageContext.request.contextPath}/doctors?dept=General Medicine">General Medicine</a></li>
                    </ul>
                </div>

                <!-- Contact Info -->
                <div class="col-lg-3 col-md-6">
                    <h6 class="footer-heading">Contact Us</h6>
                    <ul class="footer-contact">
                        <li>
                            <i class="bi bi-geo-alt"></i>
                            <span>123 Healthcare Avenue,<br>Mumbai, Maharashtra 400001</span>
                        </li>
                        <li>
                            <i class="bi bi-telephone"></i>
                            <span>+91 98765 43210</span>
                        </li>
                        <li>
                            <i class="bi bi-envelope"></i>
                            <span>info@medcarehospital.com</span>
                        </li>
                        <li>
                            <i class="bi bi-clock"></i>
                            <span>Mon - Sat: 8:00 AM - 8:00 PM</span>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- Copyright -->
            <div class="footer-bottom">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <p class="mb-0">&copy; 2026 MedCare Hospital. All rights reserved.</p>
                    </div>
                    <div class="col-md-6 text-md-end">
                        <p class="mb-0">Designed for College Project Demonstration</p>
                    </div>
                </div>
            </div>
        </div>
    </footer>

    <!-- Bootstrap 5.3 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Custom JavaScript -->
    <script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
