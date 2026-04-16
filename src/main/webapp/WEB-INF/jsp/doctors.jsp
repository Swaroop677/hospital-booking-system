<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp">
    <jsp:param name="pageTitle" value="Our Doctors"/>
</jsp:include>

<!-- Page Banner -->
<section class="page-banner">
    <div class="container">
        <h1 class="page-title">Our Doctors</h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb justify-content-center">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home">Home</a></li>
                <li class="breadcrumb-item active">Doctors</li>
            </ol>
        </nav>
    </div>
</section>

<!-- Department Filter + Doctor Cards -->
<section class="section-padding">
    <div class="container">
        <!-- Department Filter Buttons -->
        <div class="department-filter text-center mb-5">
            <h5 class="mb-3 text-muted">Filter by Department</h5>
            <div class="filter-buttons">
                <a href="${pageContext.request.contextPath}/doctors"
                   class="btn btn-filter ${selectedDept == 'All' ? 'active' : ''}">
                    <i class="bi bi-grid me-1"></i>All
                </a>
                <c:forEach var="dept" items="${departments}">
                    <a href="${pageContext.request.contextPath}/doctors?dept=${dept.name}"
                       class="btn btn-filter ${selectedDept == dept.name ? 'active' : ''}">
                        <i class="bi ${dept.icon} me-1"></i>${dept.name}
                    </a>
                </c:forEach>
            </div>
        </div>

        <!-- Doctor Cards Grid -->
        <div class="row g-4">
            <c:forEach var="doctor" items="${doctors}">
                <div class="col-lg-4 col-md-6">
                    <div class="doctor-card">
                        <!-- Doctor Avatar -->
                        <div class="doctor-avatar">
                            <span class="avatar-initial">${doctor.imageInitial}</span>
                        </div>

                        <!-- Doctor Info -->
                        <div class="doctor-info">
                            <h5 class="doctor-name">${doctor.name}</h5>
                            <span class="doctor-dept">
                                <i class="bi bi-bookmark-fill me-1"></i>${doctor.department}
                            </span>
                            <p class="doctor-qual">${doctor.qualification}</p>

                            <div class="doctor-meta">
                                <div class="meta-item">
                                    <i class="bi bi-briefcase"></i>
                                    <span>${doctor.experience} yrs exp</span>
                                </div>
                                <div class="meta-item">
                                    <i class="bi bi-calendar3"></i>
                                    <span>${doctor.availableDays}</span>
                                </div>
                            </div>
                        </div>

                        <!-- Book Button -->
                        <a href="${pageContext.request.contextPath}/booking?doctorId=${doctor.id}"
                           class="btn btn-primary btn-sm w-100 mt-3">
                            <i class="bi bi-calendar-check me-1"></i>Book Appointment
                        </a>
                    </div>
                </div>
            </c:forEach>
        </div>

        <!-- Empty State -->
        <c:if test="${empty doctors}">
            <div class="text-center py-5">
                <i class="bi bi-search" style="font-size: 3rem; color: #ccc;"></i>
                <h4 class="mt-3 text-muted">No doctors found</h4>
                <p class="text-muted">Try selecting a different department.</p>
                <a href="${pageContext.request.contextPath}/doctors" class="btn btn-primary">
                    View All Doctors
                </a>
            </div>
        </c:if>
    </div>
</section>

<jsp:include page="footer.jsp"/>
