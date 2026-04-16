<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Book Appointment"/>
</jsp:include>

<!-- Page Banner -->
<section class="page-banner">
    <div class="container">
        <h1 class="page-title">Book an Appointment</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb justify-content-center">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="breadcrumb-item active">Book Appointment</li>
            </ol>
        </nav>
    </div>
</section>

<!-- Booking Form -->
<section class="section-padding">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8">

                <!-- Success Message (from patient registration) -->
                <c:if test="${not empty sessionScope.successMessage}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle me-2"></i>${sessionScope.successMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <% session.removeAttribute("successMessage"); %>
                </c:if>

                <!-- Error Message -->
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle me-2"></i>${errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <div class="booking-card">
                    <div class="booking-header">
                        <i class="bi bi-calendar2-check"></i>
                        <h3>Appointment Details</h3>
                        <p>Fill in the form below to schedule your appointment</p>
                    </div>

                    <form action="${pageContext.request.contextPath}/booking" method="POST"
                          id="bookingForm" novalidate>

                        <!-- Section 1: Select Department & Doctor -->
                        <div class="form-section">
                            <h5 class="form-section-title">
                                <i class="bi bi-1-circle-fill me-2"></i>Select Doctor
                            </h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="department" class="form-label">Department *</label>
                                    <select class="form-select" id="department" name="department" required>
                                        <option value="">-- Select Department --</option>
                                        <c:forEach var="dept" items="${departments}">
                                            <option value="${dept.name}">${dept.name}</option>
                                        </c:forEach>
                                    </select>
                                    <div class="invalid-feedback">Please select a department.</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="doctorName" class="form-label">Doctor *</label>
                                    <select class="form-select" id="doctorName" name="doctorName" required>
                                        <option value="">-- Select Doctor --</option>
                                        <c:forEach var="doctor" items="${doctors}">
                                            <option value="${doctor.name}"
                                                    data-dept="${doctor.department}"
                                                    data-id="${doctor.id}">
                                                ${doctor.name} (${doctor.department})
                                            </option>
                                        </c:forEach>
                                    </select>
                                    <div class="invalid-feedback">Please select a doctor.</div>
                                </div>
                            </div>
                        </div>

                        <!-- Section 2: Date & Time -->
                        <div class="form-section">
                            <h5 class="form-section-title">
                                <i class="bi bi-2-circle-fill me-2"></i>Date & Time
                            </h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="appointmentDate" class="form-label">Preferred Date *</label>
                                    <input type="date" class="form-control" id="appointmentDate"
                                           name="appointmentDate" required>
                                    <div class="invalid-feedback">Please select a date.</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="timeSlot" class="form-label">Time Slot *</label>
                                    <select class="form-select" id="timeSlot" name="timeSlot" required>
                                        <option value="">-- Select Time --</option>
                                        <c:forEach var="slot" items="${timeSlots}">
                                            <option value="${slot}">${slot}</option>
                                        </c:forEach>
                                    </select>
                                    <div class="invalid-feedback">Please select a time slot.</div>
                                </div>
                            </div>
                        </div>

                        <!-- Section 3: Patient Information -->
                        <div class="form-section">
                            <h5 class="form-section-title">
                                <i class="bi bi-3-circle-fill me-2"></i>Patient Information
                            </h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="patientName" class="form-label">Full Name *</label>
                                    <input type="text" class="form-control" id="patientName"
                                           name="patientName" placeholder="Enter your full name"
                                           value="${sessionScope.patient != null ? sessionScope.patient.name : ''}"
                                           required>
                                    <div class="invalid-feedback">Please enter your name.</div>
                                </div>
                                <div class="col-md-6">
                                    <label for="patientPhone" class="form-label">Phone Number *</label>
                                    <input type="tel" class="form-control" id="patientPhone"
                                           name="patientPhone" placeholder="Enter phone number"
                                           value="${sessionScope.patient != null ? sessionScope.patient.phone : ''}"
                                           required>
                                    <div class="invalid-feedback">Please enter your phone number.</div>
                                </div>
                                <div class="col-md-4">
                                    <label for="patientAge" class="form-label">Age *</label>
                                    <input type="number" class="form-control" id="patientAge"
                                           name="patientAge" placeholder="Age" min="1" max="120"
                                           value="${sessionScope.patient != null ? sessionScope.patient.age : ''}"
                                           required>
                                    <div class="invalid-feedback">Please enter your age.</div>
                                </div>
                                <div class="col-md-4">
                                    <label for="patientGender" class="form-label">Gender *</label>
                                    <select class="form-select" id="patientGender" name="patientGender" required>
                                        <option value="">Select</option>
                                        <option value="Male"
                                            ${sessionScope.patient != null && sessionScope.patient.gender == 'Male' ? 'selected' : ''}>
                                            Male</option>
                                        <option value="Female"
                                            ${sessionScope.patient != null && sessionScope.patient.gender == 'Female' ? 'selected' : ''}>
                                            Female</option>
                                        <option value="Other"
                                            ${sessionScope.patient != null && sessionScope.patient.gender == 'Other' ? 'selected' : ''}>
                                            Other</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <!-- Spacer for layout balance -->
                                </div>
                                <div class="col-12">
                                    <label for="problemDescription" class="form-label">Problem Description</label>
                                    <textarea class="form-control" id="problemDescription"
                                              name="problemDescription" rows="3"
                                              placeholder="Briefly describe your health concern..."></textarea>
                                </div>
                            </div>
                        </div>

                        <!-- Submit Button -->
                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-primary btn-lg px-5">
                                <i class="bi bi-check-circle me-2"></i>Confirm Booking
                            </button>
                            <p class="text-muted mt-2 small">
                                <i class="bi bi-info-circle me-1"></i>
                                All fields marked with * are required
                            </p>
                        </div>
                    </form>
                </div>

                <!-- Not Registered? -->
                <div class="text-center mt-4">
                    <p class="text-muted">
                        New patient? 
                        <a href="${pageContext.request.contextPath}/patient" class="text-primary fw-semibold">
                            Register first <i class="bi bi-arrow-right"></i>
                        </a>
                        to auto-fill your details.
                    </p>
                </div>

            </div>
        </div>
    </div>
</section>

<!-- Hidden data for JavaScript doctor filtering -->
<script>
    // Pass pre-selected doctor ID (from doctor page) to JavaScript
    var preSelectedDoctorId = "${preSelectedDoctor}";
</script>

<jsp:include page="footer.jsp"/>
