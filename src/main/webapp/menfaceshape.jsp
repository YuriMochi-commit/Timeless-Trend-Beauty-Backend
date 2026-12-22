<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
  <%@ page import="java.util.*,mycrud.menfacetype"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  	<title>Timeless Trends Beauty</title>
  <!-- Bootstrap css -->
  <link rel="stylesheet" href="assets/css/bootstrap.min.css">
  <!-- Bootstrap Icons css -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
  <!-- Swiper slider css -->
  <link rel="stylesheet" href="assets/plugins/Swiper-slider/swiper-bundle.min.css">
  <!-- Glightbox popup css -->
  <link rel="stylesheet" href="assets/plugins/glightbox/glightbox.css">
  <!-- Animate css for animation -->
  <link rel="stylesheet" href="assets/plugins/animate-css/animate.css">
  <!-- aos css (Animation on scroll ) -->
  <link rel="stylesheet" href="assets/plugins/aos/aos.css">
  <!-- Fontawesome Icons css -->
  <link rel="stylesheet" href="assets/plugins/icons/css/fontawesome.css">
  <link rel="stylesheet" href="assets/plugins/icons/css/brands.css">
  <link rel="stylesheet" href="assets/plugins/icons/css/solid.css">
  <!-- Style css -->
  <link rel="stylesheet" href="assets/css/style.css">


  <link rel="stylesheet" href="assets/css/theme.css">
</head>
<body>
	    <!-- preloader -->
  <div id="preloader"></div>
  <!-- Progress circle scroll to top -->
  <div id="progress">
    <div id="progress-value">
      <i class="bi bi-arrow-up-short"></i>
    </div>
  </div>
<!-- Black Transparent Screen -->

<!-- End -->

    <%@ include file="/WEB-INF/jspf/header.jspf" %>
    <!-- End -->
    
<jsp:useBean id="cag" class="mycrud.fashionDAO"></jsp:useBean>


 <div class="container-fluid text-center">
  <h1 class="mb-5">What is your body type?</h1>
  <div class="row row-cols-6">
    <div class="col"> <img src="assets/FaceShape/Diamond.png"></div>
    <div class="col"> <img src="assets/FaceShape/Triangle.png"></div>
    <div class="col"> <img src="assets/FaceShape/Round.png"></div>
    <div class="col"> <img src="assets/FaceShape/Heart.png"></div>
    <div class="col"> <img src="assets/FaceShape/Square.png"></div>
    <div class="col"> <img src="assets/FaceShape/Oval.png"></div>
  
    <a href="men3photo.jsp"><button type="button" class="btn btn-outline-secondary">Diamond</button></a>
    <a href="men3photo1.jsp"><button type="button" class="btn btn-outline-secondary">Triangle</button></a>
    <a href="men3photo2.jsp"><button type="button" class="btn btn-outline-secondary">Round</button></a>
    <a href="men3photo3.jsp"><button type="button" class="btn btn-outline-secondary">Heart</button></a>
    <a href="men3photo4.jsp"><button type="button" class="btn btn-outline-secondary">Square</button></a>
    <a href="men3photo5.jsp"><button type="button" class="btn btn-outline-secondary">Oval</button></a>
    </div>
</div>
      
     
   
    
      

     
     
  
</div>

    
<!--footer -->
<br><br>
 <!-- Footer section -->
 <%@ include file="/WEB-INF/jspf/footer.jspf" %>
<!-- Footer End -->


  <!-- Bootstrap js -->
  <script src="assets/js/bootstrap.bundle.min.js"></script>
  <!-- aos.js for animation on scroll -->
  <script src="assets/plugins/aos/aos.js"></script>
  <!-- Swiper slider js -->
  <script src="assets/plugins/Swiper-slider/swiper-bundle.min.js"></script>
  <!-- Glightbox js -->
  <script src="assets/plugins/glightbox/glightbox.min.js"></script>
  <!-- Script for Counter -->
  <script src="assets/plugins/counter/jquery.min.js"></script>
  <script src="assets/plugins/counter/waypoints.min.js"></script>
  <script src="assets/plugins/counter/jquery.counterup.min.js"></script>
  <!-- function.js -->
  <script src="assets/js/function.js"></script>
<script src="assets/js/site.js"></script>
</body>
</html>