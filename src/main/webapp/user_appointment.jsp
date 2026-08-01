<%@ page import="com.db.DBConnect" %>
<%@ page import="com.dao.DoctorDao" %>
<%@ page import="com.entity.Doctor" %>
<%@ page import="java.util.List" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    // Prevent caching
    response.setHeader("Cache-Control", "no-cache");
    response.setHeader("Cache-Control", "no-store");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // Get doctor ID and Name from the URL
    String docId = request.getParameter("docId");
    String docName = request.getParameter("docName");

    // Calculate the minimum date for the appointment form (tomorrow)
    LocalDate tomorrow = LocalDate.now().plusDays(1);
    String minDate = tomorrow.format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>User Appointment</title>
    <%@ include file="component/allcss.jsp" %>
    <style type="text/css">
        .paint-card {
            box-shadow: 0 0 8px 0 rgba(0, 0, 0, 1);
            background-color: rgba(255, 255, 255, 0.5); 
        }
        .container {
            background-color: rgba(255, 255, 255, 0);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;   
        }
        body {
            background: linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)), url("img/bg1.jpg");
            background-size: cover;
            background-repeat: no-repeat;
        }

        /* Styles for positioning success/error messages at bottom-right corner */
        .alert {
            position: fixed;
            bottom: 10px;
            right: 10px;
            z-index: 9999;
            width: auto;
            max-width: 300px;
            padding: 10px;
            display: block;
        }

        /* Success message color - green */
        .alert-success {
            background-color: green;
            color: white;
        }

        /* Error message color - red */
        .alert-danger {
            background-color: red;
            color: white;
        }
    </style>

    <script type="text/javascript">
        // Function to hide the alert after 3 seconds
        function hideAlert() {
            setTimeout(function() {
                var alertElement = document.querySelector('.alert');
                if (alertElement) {
                    alertElement.style.display = 'none'; // Hides the alert
                }
            }, 3000); // 3000 ms = 3 seconds
        }

        // Call the function to hide alert when the page loads
        window.onload = function() {
            var alertSuccess = document.querySelector('.alert-success');
            var alertDanger = document.querySelector('.alert-danger');
            
            // Only hide the alert if it is present on the page
            if (alertSuccess || alertDanger) {
                hideAlert();
            }
        }
    </script>
</head>
<body>
    <%@ include file="component/navbar.jsp" %>

    <br><br>
    
    <!-- Show Success or Error message only after form submission -->
    <c:if test="${not empty succMsg}">
        <div class="alert alert-success">
            ${succMsg}
        </div>
    </c:if>

    <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger">
            ${errorMsg}
        </div>
    </c:if>

    <div class="container">
        <div class="d-flex justify-content-center">
            <div class="col-md-6">
                <div class="card paint-card">
                    <div class="card-body">
                        <h1 class="text-center">Book Appointment</h1>
                        <form class="row g-3 mt-2" action="appAppointment" method="post">
                            <input type="hidden" name="userid" value="${userObj.id}">

                            <div class="col-md-6">
                                <label class="form-label">Full Name</label>
                                <input required type="text" class="form-control" name="fullname">
                            </div>

                            <div class="col-md-6">
                                <label>Gender</label>
                                <select class="form-control" name="gender" required>
                                    <option value="">--select--</option>
                                    <option value="male">Male</option>
                                    <option value="female">Female</option>
                                    <option value="others">Others</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Age</label>
                                <input required type="number" class="form-control" name="age">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Appointment Date</label>
                                <input type="date" class="form-control" name="appoint_date" required min="<%= minDate %>">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Email</label>
                                <input required type="email" class="form-control" name="email">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Phone No</label>
                                <input maxlength="10" required type="text" class="form-control" name="phno">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Diseases</label>
                                <input required type="text" class="form-control" name="diseases">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Doctor</label>
                                <select required class="form-control" name="doct">
                                    <option value="<%= docId %>"><%= docName %></option>
                                    <% 
                                        DoctorDao dao = new DoctorDao(DBConnect.getConn());
                                        List<Doctor> list = dao.getAllDoctor();
                                        for (Doctor d : list) {
                                    %>
                                    <option value="<%= d.getId() %>"><%= d.getFullName() %> (<%= d.getSpecialist() %>)</option>
                                    <% 
                                        }
                                    %>
                                </select>
                            </div>

                            <div class="col-md-12">
                                <label>Full Address</label>
                                <textarea required name="address" class="form-control" rows="3"></textarea>
                            </div>

                            <c:if test="${empty userObj}">
                                <a href="user_login.jsp" class="col-md-6 offset-md-3 btn btn-success">Submit</a>
                            </c:if>

                            <c:if test="${not empty userObj}">
                                <button class="col-md-6 offset-md-3 btn btn-warning p-2">Book Now</button>
                            </c:if>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <%@ include file="component/footer.jsp" %>
</body>
</html>
