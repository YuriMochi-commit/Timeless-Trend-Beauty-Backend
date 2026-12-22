<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<<!DOCTYPE html>
<html lang="en" data-site="jsp">

<head>
  <meta charset="UTF-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Timeless Trends Beauty </title>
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

  <!--[if IE]>
    <script src="http://html5shiv.googlecode.com/svn/trunk/html5.js"></script>
  <![endif]-->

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

  <!-- main section -->
  <main>
    <!-- Full Width Banner -->
    <section class="bg-color bg-pos-full bg-3">
      <div class="container py-5">
        <div class="row py-5">
          <div class="col-md-6 login_big-text d-flex flex-column justify-content-center">
                <h2 class="display-6">Get in Touch</h2>
                <p>Have any questions? Reach out to us from our contact form and we will get back to you shortly.</p>
          </div>
          <div class="col-md-6 text-center">
            
          </div>
        </div>
      </div>
    </section>
    <!-- Full Width Banner End -->
    <!-- Body Section -->
    <section class="section pb-0">
      <div class="container">
        <div class="row g-4">
          <div class="col-lg-5 text-styling">
            <div class="d-flex flex-row">
              <div class="fs-3 me-4 mt-n1"><i class="bi bi-geo-alt"></i></div>
              <div>
                  <h5>Taungoo</h5>
                  <div class="mt-0 mb-3">University of computer studies<br>
                   </div>
              </div>
          </div>
          <div class="d-flex flex-row">
              <div class="fs-3 me-4 mt-n1"><i class="bi bi-telephone"></i></div>
              <div>
                  <h5 class="mb-1">Phone</h5>
                  <p>
                   +959 980084844<br>
                   +959 793712636
                  </p>
              </div>
          </div>
          <div class="d-flex flex-row">
              <div class="fs-3 me-4 mt-n1"><i class="bi bi-envelope"></i></div>
              <div class="">
                  <h5 class="mb-1">Email</h5>
                  <p class="mb-0">
                      <a href="mailto:example@gmail.com">timelesstrendbeauty@gmail.bom</a>
                  </p>
                  <p class="mb-0">
                      <a href="mailto:info@gmail.com">suggestion@gmail.com</a>
                  </p>
              </div>
          </div>
          </div>
          <div class="col-lg-7 text-styling">
            <!-- Heading -->
        <div class="text-center">
          <h3>Send a Message</h3>
          <p>Reach out to us from our contact form and we will get back to you shortly.</p>
          </div>
          <!-- Heading End -->
          <!-- Form -->
          <form action="https://formsubmit.co/a81a22b6e5be2837385c0a77453ff44f" method="post">
          <div class="message"></div>
          <div class="row gx-4 formstyle mb-5">
              <div class="col-md-6">
                  <div class="form-floating mb-4">
                      <input type="text" name="fname" class="form-control form-control-shadow" id="first_name" placeholder="Name" required>
                      <label for="first_name">First Name *</label>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="form-floating mb-4">
                      <input type="text" name="lname" class="form-control form-control-shadow" id="Last_name" placeholder="Name" required>
                      <label for="Last_name">Last Name *</label>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="form-floating mb-4">
                      <input type="email" name="email" class="form-control form-control-shadow" id="email" placeholder="Name" required>
                      <label for="email">Email *</label>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="form-floating mb-4">
                      <select class="form-select form-control-shadow" aria-label="Default select example" name="menu">
                          <option selected>Open this select menu</option>
                          <option value="1">One</option>
                          <option value="2">Two</option>
                          <option value="3">Three</option>
                        </select>      
                  </div>
              </div>
              <div class="col-12">
                  <div class="form-floating mb-4">
                      <textarea class="form-control form-control-shadow" name="message" id="message" rows="3" style="height:150px;" placeholder="Message"></textarea>
                      <label for="message" class="form-label" >Message</label>
                  </div>
              </div>
              <div class="col-12 text-center">
                  <input type="submit" class="btn btn-primary btn-size btn-mt" value="Send Message">
              </div>
          </div>
      </form>
      <!-- Form End -->
           </div>
        </div>
      </div>
    </section>
    
    <!-- Body Section End -->

    <!-- Google map -->
    <section class="section pb-0 pt-2">
      <div class="container-fluid px-0">
        <div class="row">
          <div class="col-md-12">
             <!-- Map -->
             <div class="map map-full rounded-start rounded-lg-start">
              <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d224611.80361386883!2d77.17898668455805!3d28.402371868034386!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x390cdc15f5a424b1%3A0xe4f50576c850e0f2!2sFaridabad%2C%20Haryana!5e0!3m2!1sen!2sin!4v1665013474909!5m2!1sen!2sin"  style="border:0; width: 100%; height: 400px;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
              </div>
              <!-- Map End --> 
          </div>
        </div>
      </div>
    </section>
  </main>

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