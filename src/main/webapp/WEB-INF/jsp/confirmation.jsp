<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Booking Confirmed"/>
</jsp:include>

<!-- Confirmation Content -->
<section class="section-padding">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-7">

                <!-- Error State -->
                <c:if test="${not empty errorMessage}">
                    <div class="confirmation-card text-center">
                        <div class="confirm-icon error">
                            <i class="bi bi-exclamation-triangle"></i>
                        </div>
                        <h3 class="text-danger">${errorMessage}</h3>
                        <a href="${pageContext.request.contextPath}/booking" class="btn btn-primary mt-3">
                            <i class="bi bi-arrow-left me-2"></i>Go to Booking Page
                        </a>
                    </div>
                </c:if>

                <!-- Success State -->
                <c:if test="${not empty appointment}">
                    <div class="confirmation-card">
                        <!-- Success Header -->
                        <div class="confirm-header text-center">
                            <div class="confirm-icon success">
                                <i class="bi bi-check-lg"></i>
                            </div>
                            <h2 class="confirm-title">Appointment Booked!</h2>
                            <p class="confirm-subtitle">
                                Your appointment has been successfully scheduled.
                                Please save your appointment ID for reference.
                            </p>
                        </div>

                        <!-- Appointment ID Badge -->
                        <div class="appointment-id-box text-center">
                            <span class="id-label">Appointment ID</span>
                            <span class="id-number">#${appointment.id}</span>
                        </div>

                        <!-- Appointment Details -->
                        <div class="confirm-details">
                            <h5 class="details-heading">
                                <i class="bi bi-clipboard2-data me-2"></i>Appointment Summary
                            </h5>

                            <div class="detail-row">
                                <div class="detail-label">
                                    <i class="bi bi-person-badge"></i> Doctor
                                </div>
                                <div class="detail-value">${appointment.doctorName}</div>
                            </div>

                            <div class="detail-row">
                                <div class="detail-label">
                                    <i class="bi bi-building"></i> Department
                                </div>
                                <div class="detail-value">${appointment.department}</div>
                            </div>

                            <div class="detail-row">
                                <div class="detail-label">
                                    <i class="bi bi-calendar3"></i> Date
                                </div>
                                <div class="detail-value">${appointment.date}</div>
                            </div>

                            <div class="detail-row">
                                <div class="detail-label">
                                    <i class="bi bi-clock"></i> Time
                                </div>
                                <div class="detail-value">${appointment.timeSlot}</div>
                            </div>

                            <hr class="my-3">

                            <div class="detail-row">
                                <div class="detail-label">
                                    <i class="bi bi-person"></i> Patient
                                </div>
                                <div class="detail-value">${appointment.patientName}</div>
                            </div>

                            <div class="detail-row">
                                <div class="detail-label">
                                    <i class="bi bi-telephone"></i> Phone
                                </div>
                                <div class="detail-value">${appointment.patientPhone}</div>
                            </div>

                            <div class="detail-row">
                                <div class="detail-label">
                                    <i class="bi bi-person-vcard"></i> Age / Gender
                                </div>
                                <div class="detail-value">
                                    ${appointment.patientAge} years / ${appointment.patientGender}
                                </div>
                            </div>

                            <c:if test="${not empty appointment.problemDescription && appointment.problemDescription != 'Not specified'}">
                                <div class="detail-row">
                                    <div class="detail-label">
                                        <i class="bi bi-chat-text"></i> Concern
                                    </div>
                                    <div class="detail-value">${appointment.problemDescription}</div>
                                </div>
                            </c:if>

                            <div class="detail-row">
                                <div class="detail-label">
                                    <i class="bi bi-clock-history"></i> Booked At
                                </div>
                                <div class="detail-value text-muted">${appointment.bookingTime}</div>
                            </div>
                        </div>

                        <!-- Action Buttons -->
                        <div class="confirm-actions text-center">
                            <button onclick="window.print()" class="btn btn-outline-primary me-2">
                                <i class="bi bi-printer me-1"></i>Print
                            </button>
                            <a href="${pageContext.request.contextPath}/booking" class="btn btn-primary">
                                <i class="bi bi-plus-circle me-1"></i>Book Another
                            </a>
                        </div>

                        <!-- Note -->
                        <div class="confirm-note">
                            <i class="bi bi-info-circle me-2"></i>
                            Please arrive 15 minutes before your scheduled appointment time.
                            Bring any relevant medical reports or prescriptions.
                        </div>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</section>

<jsp:include page="footer.jsp"/>
