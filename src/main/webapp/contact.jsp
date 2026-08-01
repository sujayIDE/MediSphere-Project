<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<%@include file="component/allcss.jsp"%>
<%@include file="component/navbar.jsp"%>
<style>
  .hospital-info-box {
    border: 2px solid black;
    border-radius: 8px; 
    padding: 20px;
    margin: 30px auto;
    width: 60%;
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

  .contact-form {
    margin-top: 30px;
  }

  .contact-form input, .contact-form textarea {
    width: 100%;
    padding: 12px;
    margin: 8px 0;
    border: 1px solid #ccc;
    border-radius: 6px;
  }

  .contact-form button {
    background-color: #007BFF;
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
  }

  .contact-form button:hover {
    background-color: #0056b3;
  }
</style>
</head>
<body>
<br><br><br>

<div class="hospital-info-box">
  <h2>Contact MediSphere</h2>
  <p class="l">At MediSphere, we're here to assist you with doctor appointments, medicine orders, and any healthcare queries you may have. Feel free to reach out!</p>

  <p class="l"><b>📍 Location:</b> MediSphere Healthcare</p>
  <p class="l"><b>📞 Phone:</b> +91-8975132553</p>
  <p class="l"><b>📧 Email:</b> support@medisphere.in</p>

  <div class="contact-form">
    <form action="contactServlet" method="post">
      <label class="l">Your Name</label>
      <input type="text" name="name" required>

      <label class="l">Your Email</label>
      <input type="email" name="email" required>

      <label class="l">Message</label>
      <textarea name="message" rows="5" required></textarea>

      <button type="submit">Send Message</button>
    </form>
  </div>
</div>

</body>
</html>
