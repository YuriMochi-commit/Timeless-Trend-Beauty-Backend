<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" data-site="jsp">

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
  <!-- End -->

  <!-- main section -->
  <main>
    <!-- Full Width Banner -->
    <section class="bg-color bg-pos-full gradient-bg01" >
      <div class="container pt-7 pb-20 py-sm-4 text-center" >
        <div class="row">
          <div class="col-md-8 mx-auto login_big-text">
                <h2 class="display-6">Sign Up</h2>
                <nav aria-label="breadcrumb" class="page__header-navigation d-inline-block">
                  <!-- <ol class="breadcrumb mb-1">
                    <li class="breadcrumb-item"><a href="index.jsp">Home</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Sign Up</li>
                  </ol> -->
                </nav>
          </div>
        </div>
      </div>
    </section>
    <!-- Full Width Banner End -->
    <!-- Registration Form -->
    <section class="section">
        <div class="container">
          <div class="row gx-xl-5 gy-4 py-5">
            <div class="col-lg-6 mx-auto">
              <div class="card p-2 p-md-5 rounded-3 card-shadow mt-n12">
                  <div class="card-body text-center login-form">
                      <h3 class="mb-2 text-start">Registration Form</h3>
                      <p class="text-start lead mb-4">Registration takes less than a minute.</p>
                      <!-- Form -->
                      <form action="signup" class="formstyle mb-3" method="post">
<% String err = request.getParameter("error"); %>
                        <% if (err != null) { %><div class="alert alert-danger py-2" role="alert"><%= mycrud.Html.esc(err) %></div><% } %>

                          <div class="form-floating mb-4">
                              <input type="text" class="form-control form-control-shadow" placeholder="Name" id="username" name="name" required maxlength="100">
                              <label for="name">Name</label>
                            </div>
                          <div class="form-floating mb-4">
                          <input type="email" class="form-control form-control-shadow" placeholder="email" id="email" name="email" required>
                          <label for="loginEmail">Email</label>
                        </div>
                        <div class="form-floating mb-4">
                          <input type="password" class="form-control form-control-shadow" placeholder="Password" id="password-field" name="password" required minlength="6">
                          <span class="password-hide-unhide"><i class="bi bi-eye"></i></span>
                          <label for="password-field">Password</label>
                        </div>
                         <div class="form-floating mb-4">
                          <input type="password" class="form-control form-control-shadow" placeholder="Confirm Password" id="cpassword-field" name="cpassword" required>
                          <span class="password-hide-unhide"><i class="bi bi-eye"></i></span>
                          <label for="cpassword-field">Confirm Password</label>
                        </div>
                        <button type="submit" class="btn btn-login btn-primary w-100 mb-2">Sign Up</button>
                       
                      </form>
                      <!-- Form -->
                      <p class="mb-0">
                          Already have an account? <a href="login.jsp" class="link_type-green fw-bolder fs-6"> Sign In</a>
                      </p>
                      <!-- <div class="divder-line">
                        or
                      </div>
                      <nav class="nav social justify-content-center text-center">
                        <a href="#" class="btn rounded-circle btn-sm btn-google">
                          <i class="bi bi-google"></i>
                        </a>
                        <a href="#" class="btn rounded-circle btn-circle btn-sm btn-facebook">
                          <i class="bi bi-facebook"></i>
                        </a>
                        <a href="#" class="btn rounded-circle btn-circle btn-sm btn-twitter">
                          <i class="bi bi-twitter"></i>
                        </a>
                      </nav> -->
                      
                  </div>
              </div>
            </div>
            </div>
          </div>
      </section>
      <!-- Registration Form End -->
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
<script>document.querySelectorAll('.password-hide-unhide').forEach(function(eye){eye.addEventListener('click',function(){var i=eye.parentElement.querySelector('input');i.type=i.type==='password'?'text':'password';});});</script>
</body>

</html>