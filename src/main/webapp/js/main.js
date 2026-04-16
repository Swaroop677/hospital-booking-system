/**
 * main.js - Client-side JavaScript for Hospital Booking System
 * 
 * Handles:
 * 1. Navbar scroll effect
 * 2. Department → Doctor filtering on booking page
 * 3. Date picker minimum date enforcement
 * 4. Form validation
 * 5. Admin table search
 * 6. Pre-selecting doctor from URL parameter
 */

// ============================================= //
//           1. NAVBAR SCROLL EFFECT             //
// ============================================= //
window.addEventListener('scroll', function() {
    var navbar = document.getElementById('mainNavbar');
    if (navbar) {
        if (window.scrollY > 50) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
    }
});

// ============================================= //
//     2. DEPARTMENT → DOCTOR FILTERING          //
// ============================================= //
document.addEventListener('DOMContentLoaded', function() {

    var deptSelect = document.getElementById('department');
    var doctorSelect = document.getElementById('doctorName');

    if (deptSelect && doctorSelect) {
        // Store all doctor options for filtering
        var allOptions = [];
        var options = doctorSelect.querySelectorAll('option[data-dept]');
        for (var i = 0; i < options.length; i++) {
            allOptions.push({
                value: options[i].value,
                text: options[i].textContent,
                dept: options[i].getAttribute('data-dept'),
                id: options[i].getAttribute('data-id')
            });
        }

        // Filter doctors when department changes
        deptSelect.addEventListener('change', function() {
            var selectedDept = this.value;
            
            // Clear current options
            doctorSelect.innerHTML = '<option value="">-- Select Doctor --</option>';

            // Add filtered options
            for (var i = 0; i < allOptions.length; i++) {
                if (selectedDept === '' || allOptions[i].dept === selectedDept) {
                    var opt = document.createElement('option');
                    opt.value = allOptions[i].value;
                    opt.textContent = allOptions[i].text;
                    opt.setAttribute('data-dept', allOptions[i].dept);
                    opt.setAttribute('data-id', allOptions[i].id);
                    doctorSelect.appendChild(opt);
                }
            }
        });

        // Handle pre-selected doctor (coming from doctor page "Book Now" button)
        if (typeof preSelectedDoctorId !== 'undefined' && preSelectedDoctorId !== '') {
            for (var i = 0; i < allOptions.length; i++) {
                if (allOptions[i].id === preSelectedDoctorId) {
                    // Set the department first
                    deptSelect.value = allOptions[i].dept;
                    // Trigger the change event to filter doctors
                    deptSelect.dispatchEvent(new Event('change'));
                    // Then select the doctor
                    setTimeout(function() {
                        for (var j = 0; j < doctorSelect.options.length; j++) {
                            if (doctorSelect.options[j].getAttribute('data-id') === preSelectedDoctorId) {
                                doctorSelect.selectedIndex = j;
                                break;
                            }
                        }
                    }, 100);
                    break;
                }
            }
        }
    }

    // ============================================= //
    //     3. DATE PICKER - PREVENT PAST DATES       //
    // ============================================= //
    var dateInput = document.getElementById('appointmentDate');
    if (dateInput) {
        // Set minimum date to today
        var today = new Date();
        var year = today.getFullYear();
        var month = String(today.getMonth() + 1).padStart(2, '0');
        var day = String(today.getDate()).padStart(2, '0');
        dateInput.setAttribute('min', year + '-' + month + '-' + day);

        // Set maximum date to 30 days from now
        var maxDate = new Date();
        maxDate.setDate(maxDate.getDate() + 30);
        var maxYear = maxDate.getFullYear();
        var maxMonth = String(maxDate.getMonth() + 1).padStart(2, '0');
        var maxDay = String(maxDate.getDate()).padStart(2, '0');
        dateInput.setAttribute('max', maxYear + '-' + maxMonth + '-' + maxDay);
    }

    // ============================================= //
    //          4. FORM VALIDATION                   //
    // ============================================= //
    var forms = document.querySelectorAll('form[novalidate]');
    for (var i = 0; i < forms.length; i++) {
        forms[i].addEventListener('submit', function(event) {
            if (!this.checkValidity()) {
                event.preventDefault();
                event.stopPropagation();
            }
            this.classList.add('was-validated');
        });
    }

    // ============================================= //
    //       5. ADMIN TABLE SEARCH FILTER            //
    // ============================================= //
    var searchInput = document.getElementById('searchInput');
    var appointmentsTable = document.getElementById('appointmentsTable');

    if (searchInput && appointmentsTable) {
        searchInput.addEventListener('keyup', function() {
            var filter = this.value.toLowerCase();
            var rows = appointmentsTable.querySelectorAll('tbody tr');

            for (var i = 0; i < rows.length; i++) {
                var text = rows[i].textContent.toLowerCase();
                if (text.indexOf(filter) > -1) {
                    rows[i].style.display = '';
                } else {
                    rows[i].style.display = 'none';
                }
            }
        });
    }

    // ============================================= //
    //       6. SMOOTH SCROLL ANIMATIONS             //
    // ============================================= //
    // Add fade-in animation to elements as they scroll into view
    var observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    var observer = new IntersectionObserver(function(entries) {
        entries.forEach(function(entry) {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);

    // Apply to cards and sections
    var animateElements = document.querySelectorAll(
        '.feature-card, .department-card, .doctor-card, .mvv-card, .visual-card, .admin-stat-card'
    );

    animateElements.forEach(function(el) {
        el.style.opacity = '0';
        el.style.transform = 'translateY(20px)';
        el.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(el);
    });
});
