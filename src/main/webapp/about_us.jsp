<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<%@include file="component/allcss.jsp"%>
<%@include file="component/navbar.jsp"%>
<style >

  .hospital-info-box {
    border: 2px solid black;
    border-radius: 8px; 
    padding: 20px;
    margin: 30px auto;
    width: 90%;
    max-width: 1200px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.4); 
  }

  .hospital-info-box .l {
    font-size: 16px;
    line-height: 1.6;
    margin-bottom: 10px;
    color: #333;
  }

  .hospital-info-box a {
    color: #007BFF;
    text-decoration: none;
  }

  .hospital-info-box a:hover {
    text-decoration: underline;
  }

  .hospital-info-box h2 {
    font-size: 24px;
    color: #007BFF;
    margin-bottom: 15px;
  }

  .hospital-info-box p {
    margin-bottom: 15px;
  }

</style>
</head>
<body>
<br><br><br>
<div class="hospital-info-box">
  <h2>Welcome to MediSphere</h2>
  <p class="l">MediSphere is a modern healthcare platform that simplifies the way you access medical care. Whether you're looking to book a doctor appointment or order medicines online, MediSphere offers a seamless and reliable experience.</p>
  <p class="l">Designed with patients in mind, our platform connects you with certified doctors across various specialties and ensures timely consultations, whether online or in-person. Our integrated pharmacy service brings authentic medicines directly to your doorstep with just a few clicks.</p>
  <p class="l"><b>One-Stop Healthcare Solution:</b> From appointment scheduling and consultation to medicine delivery, everything is available on a single platform.</p>
  <p class="l"><b>Certified Medical Professionals:</b> Get consultations from verified and experienced doctors across general medicine, pediatrics, dermatology, cardiology, and more.</p>
  <p class="l"><b>Online Pharmacy with Home Delivery:</b> Order prescription or over-the-counter medicines and get them delivered at your convenience, anywhere in India.</p>
  <p class="l"><b>Personalized Health Services:</b> MediSphere allows you to manage your medical history, prescriptions, and reports securely in one place.</p>
  <p class="l"><b>24/7 Support and Emergency Booking:</b> Reach out to doctors anytime and book emergency slots instantly when you need urgent care.</p>
  <p class="l"><b>User-Friendly Interface:</b> Whether you're a tech-savvy user or a first-timer, MediSphere is designed to offer a smooth and intuitive experience on both web and mobile platforms.</p>
</div>

 <%@ include file="component/footer.jsp" %>
</body>
</html>