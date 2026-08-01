<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>User Login Page</title>
    <%@include file="component/allcss.jsp"%>

    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        .paint-card {
            width: 500px;
            box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
            padding: 50px;
            padding-top: 30px;
            border-radius: 12px;
            background-color: #fff;
        }

        .full-height-center {
            height: 100vh;
            display: flex;
            justify-content: flex-start;
            align-items: center;
            padding-left: 300px;
        }

        .btns {
            font-size: 20px;
            font-weight: 600;
            color: #fff;
            cursor: pointer;
            height: 55px;
            text-align: center;
            border: none;
            background-size: 300% 100%;
            border-radius: 50px;
            transition: all .4s ease-in-out;
            background-image: linear-gradient(to right, #25aae1, #4481eb, #04befe, #3f86ed);
            box-shadow: 0 4px 15px 0 rgba(65, 132, 234, 0.75);
        }

        .btns:hover {
            background-position: 100% 0;
        }

        .password-wrapper {
            position: relative;
        }

        .password-wrapper input {
            padding-right: 40px;
        }

        .password-wrapper i#togglePassword {
            position: absolute;
            top: 50%;
            right: 10px;
            transform: translateY(-50%);
            cursor: pointer;
            color: #555;
        }

        /* Toast Popup */
        .toast-popup {
            position: fixed;
            bottom: 30px;
            right: 30px;
            background-color: #28a745;
            color: white;
            padding: 16px 24px;
            border-radius: 6px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            z-index: 9999;
            display: none;
            animation: fadeInOut 4s forwards;
        }

        @keyframes fadeInOut {
            0% { opacity: 0; transform: translateY(20px); }
            10% { opacity: 1; transform: translateY(0); }
            90% { opacity: 1; transform: translateY(0); }
            100% { opacity: 0; transform: translateY(20px); display: none; }
        }
    </style>
</head>
<body>
    <%@include file="component/navbar.jsp"%>

    <!-- ✅ Toast for logout success -->
    <c:if test="${not empty succMsg}">
        <div id="successToast" class="toast-popup">${succMsg}</div>
        <c:remove var="succMsg" scope="session" />
        <script>
            document.addEventListener("DOMContentLoaded", function () {
                const toast = document.getElementById("successToast");
                toast.style.display = "block";
                setTimeout(() => toast.style.display = "none", 4000);
            });
        </script>
    </c:if>

    <div class="container-fluid full-height-center">
        <div class="row justify-content-center">
            <div class="col-md-4">
                <div class="card paint-card">
                    <div class="card-body">
                        <h2 class="text-center">User Login</h2>

                        <!-- Error Message -->
                        <c:if test="${not empty errorMsg}">
                            <p class="text-center text-danger fs-5">${errorMsg}</p>
                            <c:remove var="errorMsg" scope="session" />
                        </c:if>

                        <!-- Login Form -->
                        <form action="userLogin" method="post">
                            <div class="mb-3">
                                <label class="form-label mt-4">
                                    <i class="fa-solid fa-envelope me-2"></i>Email address
                                </label>
                                <input required name="email" type="email" class="form-control" placeholder="Enter your email">
                            </div>

                            <div class="mb-3">
                                <label class="form-label">
                                    <i class="fa-solid fa-lock me-2"></i>Password
                                </label>
                                <div class="password-wrapper">
                                    <input required name="password" id="password" type="password" class="form-control" placeholder="Enter your password">
                                    <i class="fa-regular fa-eye" id="togglePassword"></i>
                                </div>
                            </div>

                            <a href="forgot_password.jsp" class="text-decoration-none">Forgot password?</a>
                            <button type="submit" class="btns col-md-12 mt-3">Login</button>
                        </form>

                        <p class="mt-3 fs-5">Don't have an account?
                            <a href="signup.jsp" class="text-decoration-none text-danger">Sign up</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 👁️ Toggle Password Script -->
    <script>
        const togglePassword = document.querySelector("#togglePassword");
        const passwordField = document.querySelector("#password");

        togglePassword.addEventListener("click", function () {
            const type = passwordField.getAttribute("type") === "password" ? "text" : "password";
            passwordField.setAttribute("type", type);
            this.classList.toggle("fa-eye-slash");
        });
    </script>
</body>
</html>
