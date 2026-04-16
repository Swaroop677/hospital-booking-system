<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Patient Registration"/>
</jsp:include>

<!-- Page Banner -->
<section class="page-banner">
    <div class="container">
        <h1 class="page-title">Patient Registration</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb justify-content-center">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="breadcrumb-item active">Register</li>
            </ol>
        </nav>
    </div>
</section>

<!-- Registration Form -->
<section class="section-padding">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-7">

                <!-- Error Message -->
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle me-2"></i>${errorMessage}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Already Registered Info -->
                <c:if test="${not empty patient}">
                    <div class="alert alert-info alert-dismissible fade show" role="alert">
                        <i class="bi bi-info-circle me-2"></i>
                        You are already registered as <strong>${patient.name}</strong>.
                        You can update your details below.
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <div class="booking-card">
                    <div class="booking-header">
                        <i class="bi bi-person-plus"></i>
                        <h3>Register New Patient</h3>
                        <p>Please fill in your details. This information will be used when booking appointments.</p>
                    </div>

                    <form action="${pageContext.request.contextPath}/patient" method="POST"
                          id="patientForm" novalidate>

                        <div class="row g-3">
                            <!-- Full Name -->
                            <div class="col-md-6">
                                <label for="name" class="form-label">Full Name *</label>
                                <input type="text" class="form-control" id="name" name="name"
                                       placeholder="Enter your full name"
                                       value="${patient != null ? patient.name : ''}" required>
                                <div class="invalid-feedback">Please enter your name.</div>
                            </div>

                            <!-- Phone -->
                            <div class="col-md-6">
                                <label for="phone" class="form-label">Phone Number *</label>
                                <input type="tel" class="form-control" id="phone" name="phone"
                                       placeholder="Enter phone number"
                                       value="${patient != null ? patient.phone : ''}" required>
                                <div class="invalid-feedback">Please enter your phone number.</div>
                            </div>

                            <!-- Age -->
                            <div class="col-md-4">
                                <label for="age" class="form-label">Age *</label>
                                <input type="number" class="form-control" id="age" name="age"
                                       placeholder="Age" min="1" max="120"
                                       value="${patient != null ? patient.age : ''}" required>
                                <div class="invalid-feedback">Please enter your age.</div>
                            </div>

                            <!-- Gender -->
                            <div class="col-md-4">
                                <label for="gender" class="form-label">Gender *</label>
                                <select class="form-select" id="gender" name="gender" required>
                                    <option value="">Select</option>
                                    <option value="Male" ${patient != null && patient.gender == 'Male' ? 'selected' : ''}>
                                        Male</option>
                                    <option value="Female" ${patient != null && patient.gender == 'Female' ? 'selected' : ''}>
                                        Female</option>
                                    <option value="Other" ${patient != null && patient.gender == 'Other' ? 'selected' : ''}>
                                        Other</option>
                                </select>
                            </div>

                            <!-- Email -->
                            <div class="col-md-4">
                                <label for="email" class="form-label">Email</label>
                                <input type="email" class="form-control" id="email" name="email"
                                       placeholder="Email address"
                                       value="${patient != null ? patient.email : ''}">
                            </div>

                            <!-- Address -->
                            <div class="col-12">
                                <label for="address" class="form-label">Address</label>
                                <textarea class="form-control" id="address" name="address"
                                          rows="2" placeholder="Enter your address">${patient != null ? patient.address : ''}</textarea>
                            </div>
                        </div>

                        <!-- Submit Button -->
                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-primary btn-lg px-5">
                                <i class="bi bi-person-check me-2"></i>Register & Continue to Booking
                            </button>
                        </div>
                    </form>
                </div>

                <!-- Already have registration -->
                <div class="text-center mt-4">
                    <p class="text-muted">
                        Already registered?
                        <a href="${pageContext.request.contextPath}/booking" class="text-primary fw-semibold">
                            Skip to Booking <i class="bi bi-arrow-right"></i>
                        </a>
                    </p>
                </div>
            </div>
        </div>
    </div>
</section>

<jsp:include page="footer.jsp"/>
