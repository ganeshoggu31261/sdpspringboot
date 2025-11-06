<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
<style>
  /* General reset */
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
  }

  /* Fullscreen home section */
  .home {
    display: flex;
    align-items: center;
    justify-content: center;
    height: 100vh;
   background-image: linear-gradient(to right, #D7E7FF, #80B3FF);
    text-align: center;
    color: #333;
    padding: 20px;
  }

  .myp1 {
    font-weight: bold;
    font-size: 2.5em;
    margin-bottom: 0.5em;
  }

  .myp2 {
    font-size: 1.5em;
    line-height: 1.6;
    margin-top: 0.5em;
  }

  /* Section container styling */
  .section-container {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 80px;
    background: linear-gradient(to right, #D7E7FF, #80B3FF);
    min-height: 100vh;
  }

  .section-card {
    display: flex;
    width: 90%;
    max-width: 1400px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    background: #E6FFFA;
    border-radius: 10px;
    overflow: hidden;
  }

  .image-section {
    flex: 0 0 500px;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    margin-left: 30px;
    margin-top: 30px;
  }
  
  .image-section1 {
    flex: 0 0 500px; /* Adjust the width if needed */
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
    margin-left: 30px;
    margin-top: 30px;
    width: 100%;
    padding: 20px; /* Add padding for space */
  }

  .image-section img {
    width: 100%;
    height: auto;
    object-fit: cover;
  }

  .image-section1 img {
    width: 100%; /* Make the image fill the section */
    height: auto;
    max-height: 300px; /* Adjust max height to increase image size */
    object-fit: cover;
  }

  .content-section {
    flex: 1;
    padding: 40px;
    color: #333;
    font-size: 1.2em;
  }

  .content-section h2 {
    font-size: 2em;
    margin-bottom: 0.5em;
  }

  .content-section p {
    line-height: 1.6;
  }

  /* Decorative wavy divider */
  .wave-divider {
    background: linear-gradient(to right, #D7E7FF, #80B3FF);
    height: 100px;
    position: relative;
  }

  .wave-divider::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100px;
    background: url('https://www.svgrepo.com/show/204006/wave-sea-ocean.svg') repeat-x;
    transform: translateY(-70px);
    opacity: 0.2;
  }

  /* Divider line between sections */
  .divider {
    height: 4px;
    background-color: #80B3FF;
    margin: 40px 0;
    width: 80%;
    max-width: 1400px;
    margin-left: auto;
    margin-right: auto;
  }

  /* Footer styling */
  footer {
    background-color: #333;
    color: #fff;
    text-align: center;
    padding: 20px;
    font-size: 0.9em;
  }

  /* Social icons styling */
  .social-icons {
    display: flex;
    justify-content: center;
    gap: 15px;
    margin-top: 10px;
  }

  .social-icons img {
    width: 30px;
    height: 30px;
  }

  /* Additional decorative element for social icons */
  .social-divider {
    height: 4px;
    background-color: #80B3FF;
    margin: 20px 0;
    width: 80%;
    max-width: 1400px;
    margin-left: auto;
    margin-right: auto;
  }
</style>
</head>
<body>

<%@include file="mainnavbar.jsp" %>

<section class="home">
  <div>
    <p class="myp1">Design solutions and ideas to enhance the value of residential properties for the Indian
middle class. The platform should provide recommendations and tools to make homes more
attractive and valuable.</p>
    <p class="myp2">Your voice matters - report concerns, provide feedback,<br> and stay engaged with your elected officials.</p>
  </div>
</section>
<div class="social-divider"></div> 
<section class="section-container">
  <div class="section-card">
    <div class="image-section">
      <img src="https://media.istockphoto.com/id/816887384/photo/about-us.jpg?s=612x612&w=0&k=20&c=2X8lobqw8nUWHMshyfcExb7jmF73u9XzIBAsVMjLFv4=" alt="About Us Image">
    </div>
    <div class="content-section">
      <h2>ABOUT</h2>
      <p>Welcome to HomeValue+, your trusted companion in transforming residential properties into valuable and attractive homes for the Indian middle class. Our mission is to empower homeowners with the right tools, ideas, and recommendations to enhance their living spaces and maximize their property’s potential.

At HomeValue+, we understand that your home is not just a place to live but a significant investment and a source of pride. That’s why we are dedicated to providing innovative and practical solutions tailored to the unique needs and aspirations of the Indian middle-class community.

Our Vision
To redefine homeownership by making property enhancement accessible, affordable, and impactful for everyone.

Our Mission
To inspire and guide homeowners in creating homes that reflect their personality, meet their needs, and increase long-term value.
</p>
    </div>
  </div>
</section>

<div class="wave-divider"></div>

<div class="divider"></div> <!-- Divider line between About and Contact -->

<section class="section-container">
  <div class="section-card">
    <div class="content-section">
      <h2>CONTACT US</h2>
      <p>We value your feedback and are here to help with any questions or concerns. Please feel free to reach out using the following contact details or submit an inquiry through the form below.</p>
      <p>Email: support@citizenrepconnect.com<br>
         Phone: +1-800-555-0123<br>
         Address: 123 Civic Engagement Lane, Governance City, State, ZIP</p>
      <p>For technical support or assistance navigating the platform, our team is available Monday to Friday, 9 AM - 5 PM. Thank you for helping us build a more transparent and responsive government.</p>
    </div>
    <div class="image-section1">
      <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNDuU4Buq0L-bPAhlTo-N9C-ILrht2A_VxSA&s" alt="Contact Us Image">
    </div>
  </div>
</section>

<!-- Divider for social icons -->

<footer>
  <p>&copy; 2024 CitizenRepConnect. All Rights Reserved.</p>
  <div class="social-icons">
    <a href="https://facebook.com" target="_blank">
      <img src="https://upload.wikimedia.org/wikipedia/commons/5/51/Facebook_f_logo_%282019%29.svg" alt="Facebook">
    </a>
    <a href="https://instagram.com" target="_blank">
      <img src="https://upload.wikimedia.org/wikipedia/commons/a/a5/Instagram_icon.png" alt="Instagram">
    </a>
    <a href="https://linkedin.com" target="_blank">
      <img src="https://upload.wikimedia.org/wikipedia/commons/0/01/LinkedIn_Logo.svg" alt="LinkedIn">
    </a>
  </div>
</footer>

</body>
</html>
