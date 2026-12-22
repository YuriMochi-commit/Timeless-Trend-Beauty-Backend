<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.*,mycrud.womenfashion"%>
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
<jsp:useBean id="cag" class="mycrud.fashionDAO"></jsp:useBean>

      
  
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


   <div class="section-heading-txt m-4">
    <h3 class="text-center">What types of fashion do you like?</h3>
          <div class="container-fluid mySwiper d-flex justify-content-around align-items-center flex-wrap">
            <div class="row  container">
     <%String a=request.getParameter("id");
    womenfashion c=null;
    if(a!=null){
    	int id=Integer.parseInt(a);
       c=cag.getwomenfashion(id);%>
              <div class="col-4  mb-3">
                <div class="courses card rounded_corner-4 overflow-hidden" style="width: 44 rem;">
                  <div class="img-box">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF1img() %>" alt="img" class="img-fluid primary-img">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF1img() %>" alt="img" class="img-fluid primary-hover-img">
                  </div>
                  <div class="p-4 card-body">
                   <h3 class="product-title"><a href="womenhourglassfashion.jsp?id=<%=1%>"> <div class="d-grid gap-2 col-9 mx-auto">
               <button type="button" class="btn btn-outline-secondary "><%=c.getF1name() %></button>
              </div></a></h3>
                  </div>
                </div>
              </div>
              
              
              <div class="col-4  mb-3">
                <div class="courses card rounded_corner-4 overflow-hidden" style="width: 44 rem;">
                  <div class="img-box">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF2img() %>" alt="img" class="img-fluid primary-img">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF2img() %>" alt="img" class="img-fluid primary-hover-img">
                  </div>
                  <div class="p-4 card-body">
                   <h3 class="product-title"><a href="womenhourglassfashion.jsp?id=<%=2%>"> <div class="d-grid gap-2 col-9 mx-auto">
               <button type="button" class="btn btn-outline-secondary "><%=c.getF2name() %></button>
              </div></a></h3>
                  </div>
                </div>
              </div>
              
              
              <div class="col-4  mb-3">
                <div class="courses card rounded_corner-4 overflow-hidden" style="width: 44 rem;">
                  <div class="img-box">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF3img() %>" alt="img" class="img-fluid primary-img">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF3img() %>" alt="img" class="img-fluid primary-hover-img">
                  </div>
                  <div class="p-4 card-body">
                   <h3 class="product-title"><a href="womenhourglassfashion.jsp?id=<%=3%>"> <div class="d-grid gap-2 col-9 mx-auto">
               <button type="button" class="btn btn-outline-secondary "><%=c.getF3name() %></button>
              </div></a></h3>
                  </div>
                </div>
              </div>
              
              
              <div class="col-4  mb-3">
                <div class="courses card rounded_corner-4 overflow-hidden" style="width: 44 rem;">
                  <div class="img-box">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF4img() %>" alt="img" class="img-fluid primary-img">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF4img() %>" alt="img" class="img-fluid primary-hover-img">
                  </div>
                  <div class="p-4 card-body">
                   <h3 class="product-title"><a href="womenhourglassfashion.jsp?id=<%=4%>"> <div class="d-grid gap-2 col-9 mx-auto">
               <button type="button" class="btn btn-outline-secondary "><%=c.getF4name() %></button>
              </div></a></h3>
                  </div>
                </div>
              </div>
              
              
              <div class="col-4  mb-3">
                <div class="courses card rounded_corner-4 overflow-hidden" style="width: 44 rem;">
                  <div class="img-box">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF5img() %>" alt="img" class="img-fluid primary-img">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF5img() %>" alt="img" class="img-fluid primary-hover-img">
                  </div>
                  <div class="p-4 card-body">
                   <h3 class="product-title"><a href="womenhourglassfashion.jsp?id=<%=5%>"> <div class="d-grid gap-2 col-9 mx-auto">
               <button type="button" class="btn btn-outline-secondary "><%=c.getF5name() %></button>
              </div></a></h3>
                  </div>
                </div>
              </div>
              
              
              <div class="col-4  mb-3">
                <div class="courses card rounded_corner-4 overflow-hidden" style="width: 44 rem;">
                  <div class="img-box">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF6img() %>" alt="img" class="img-fluid primary-img">
                    <img src="assets/fashionImg/womenfashion/<%=c.getF6img() %>" alt="img" class="img-fluid primary-hover-img">
                  </div>
                  <div class="p-4 card-body">
                   <h3 class="product-title"><a href="womenhourglassfashion.jsp?id=<%=6%>"> <div class="d-grid gap-2 col-9 mx-auto">
               <button type="button" class="btn btn-outline-secondary "><%=c.getF6name()%></button>
              </div></a></h3>
                  </div>
                </div>
              </div>
              
		<%}%>	
			</div>
		</div>	
		
</div>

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