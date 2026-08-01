<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Doctor Login Page</title>
<%@include file="component/allcss.jsp"%>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style type="text/css">
.paint-card{
    width:500px;
    box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
    padding:50px;
    padding-top:30px;
}
.btns {
    font-size:20px;
    font-weight: 600;
    color: #fff;
    cursor: pointer;
    height: 55px;
    text-align:center;
    border: none;
    background-size: 300% 100%;
    border-radius: 50px;
    transition: all .4s ease-in-out;
}

.btns:hover {
    background-position: 100% 0;
    transition: all .4s ease-in-out;
}

.btns{
    background-image: linear-gradient(to right, #0ba360, #3cba92, #30dd8a, #2bb673);
    box-shadow: 0 4px 15px 0 rgba(23, 168, 108, 0.75);
}
</style>
</head>
<body>
    <%@include file="component/navbar.jsp"%>
    <br><br><br><br><br>
    <div class="container p-5 ">
        <div class="row">
            <div class="col-md-4 offset-md-4 ">
                <div class="card paint-card">
                    <div class="card-body">
                        <h2 class="text-center">Doctor Login</h2>
                        
                        <c:if test="${not empty succMsg }">
                            <p class="text-center text-success fs-3">${succMsg}</p>
                            <c:remove var="succMsg" scope="session" />
                        </c:if>

                        <c:if test="${not empty errorMsg }">
                            <p class="text-center text-danger fs-5">${errorMsg}</p>
                            <c:remove var="errorMsg" scope="session" />
                        </c:if>
                        
                        <form action="doctorLogin" method="post">
                            <div class="mb-3">
                            <i class="fa-solid fa-envelope"></i>
                                <label class="form-label mt-4">Email address</label> <input required
                                    name="email" type="email" class="form-control" placeholder="Enter your email">
                            </div>
                            <div class="mb-3">
                            <i class="fa-solid fa-lock"></i>
                                <label class="form-label">Password</label> <input required
                                    name="password" type="password" class="form-control" placeholder="Enter your password">
                            </div>
                            <button type="submit" class="btns col-md-12 mt-3">Login</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Toast for Successful Logout -->
    <c:if test="${not empty logoutMsg}">
        <div class="position-fixed bottom-0 end-0 p-3" style="z-index: 11">
            <div id="logoutToast" class="toast align-items-center text-white bg-success border-0" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="d-flex">
                    <div class="toast-body">
                        ${logoutMsg}
                    </div>
                    <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
            </div>
        </div>
        <c:remove var="logoutMsg" scope="session"/>
    </c:if>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        window.onload = function() {
            var toastEl = document.getElementById('logoutToast');
            if (toastEl) {
                var toast = new bootstrap.Toast(toastEl);
                toast.show();
            }
        };
    </script>
</body>
</html>
