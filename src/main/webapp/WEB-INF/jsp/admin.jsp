<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Admin Dashboard"/>
</jsp:include>

<!-- Page Banner -->
<section class="page-banner">
    <div class="container">
        <h1 class="page-title">Admin Dashboard</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb justify-content-center">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="breadcrumb-item active">Dashboard</li>
            </ol>
        </nav>
    </div>
</section>

<!-- Dashboard Content -->
<section class="section-padding">
    <div class="container">

        <!-- Stats Cards -->
        <div class="row g-4 mb-5">
            <div class="col-lg-4 col-md-6">
                <div class="admin-stat-card">
                    <div class="admin-stat-icon bg-primary-soft">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                    <div class="admin-stat-info">
                        <h3>${totalAppointments}</h3>
                        <p>Total Appointments</p>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="admin-stat-card">
                    <div class="admin-stat-icon bg-success-soft">
                        <i class="bi bi-people"></i>
                    </div>
                    <div class="admin-stat-info">
                        <h3>${totalDoctors}</h3>
                        <p>Active Doctors</p>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="admin-stat-card">
                    <div class="admin-stat-icon bg-info-soft">
                        <i class="bi bi-building"></i>
                    </div>
                    <div class="admin-stat-info">
                        <h3>${totalDepartments}</h3>
                        <p>Departments</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Appointments Table -->
        <div class="admin-table-card">
            <div class="table-header">
                <h4><i class="bi bi-table me-2"></i>Booked Appointments</h4>
                <div class="table-actions">
                    <input type="text" class="form-control form-control-sm" id="searchInput"
                           placeholder="Search appointments..." style="width: 250px;">
                </div>
            </div>

            <c:choose>
                <c:when test="${not empty appointments}">
                    <div class="table-responsive">
                        <table class="table table-hover" id="appointmentsTable">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Patient Name</th>
                                    <th>Phone</th>
                                    <th>Doctor</th>
                                    <th>Department</th>
                                    <th>Date</th>
                                    <th>Time</th>
                                    <th>Booked At</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="appt" items="${appointments}">
                                    <tr>
                                        <td><span class="badge bg-primary">#${appt.id}</span></td>
                                        <td class="fw-semibold">${appt.patientName}</td>
                                        <td>${appt.patientPhone}</td>
                                        <td>${appt.doctorName}</td>
                                        <td>
                                            <span class="badge bg-light text-dark">
                                                ${appt.department}
                                            </span>
                                        </td>
                                        <td>${appt.date}</td>
                                        <td>${appt.timeSlot}</td>
                                        <td class="text-muted small">${appt.bookingTime}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state text-center py-5">
                        <i class="bi bi-inbox" style="font-size: 3rem; color: #ccc;"></i>
                        <h4 class="mt-3 text-muted">No Appointments Yet</h4>
                        <p class="text-muted">
                            Booked appointments will appear here.
                        </p>
                        <a href="${pageContext.request.contextPath}/booking" class="btn btn-primary">
                            <i class="bi bi-plus-circle me-1"></i>Book First Appointment
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>

<jsp:include page="footer.jsp"/>
