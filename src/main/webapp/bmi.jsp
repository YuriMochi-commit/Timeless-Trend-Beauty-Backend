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
<style type="text/css">
  .btn-radius-50 {
  border-radius: 0; /* default border radius */
  transition: border-radius 0.3s ease-in-out; /* smooth transition */
}

.btn-radius-50:hover {
  border-radius: 50%; /* border radius on hover */
}
</style>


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
    <section class="bg-color bg-pos-full gradient-bg01" >
      <div class="container pt-7 pb-20 py-sm-4 text-center" >
        <div class="row">
          <div class="col-md-8 mx-auto login_big-text">
                <h2 class="display-6">Body Shape &amp; BMI</h2>
                <nav aria-label="breadcrumb" class="page__header-navigation d-inline-block">
                   <div class="animate__animated animate__fadeInDown mt-4 ">
                        <a class="btn btn-primary btn-size shadow-1 btn-radius-50 " id="men" href="#test" >Men</a>
                
                        <a class="btn btn-primary btn-size shadow-1 btn-radius-50 " id="women" href="#test" >Women</a>
                  </div> 
                    
                </nav>
          </div>
        </div >
      </div>
    </section>
    <section>
      <div class="container">
        <h1>Body Type Calculator</h1>
        <br>
        <p>When measuring, be sure to stand straight with arms to the side. Make sure the tape is snug against the body, but not too tight such that it compresses the body (making the measurement inaccurate).</p>
        <br>
        <dl>
          <dt>Bust size</dt>
          <dd>- the circumference measured around the chest over the fullest part of the breasts, while wearing a properly fitted bra.</dd>
          <dt>Waist size</dt>
          <dd>- the smallest circumference measured around the natural waist, just above the belly button.</dd>
          <dt>High hip size</dt>
          <dd>- the circumference of the upper swell of the hip over the pelvic region. It is around 7 inches (18 cm) below the natural waist.</dd>
          <dt>Hip size</dt>
          <dd>- the largest circumference measured around the hips over the largest part of the buttocks.</dd>
        </dl>
        
      </div>
    </section>

    <section class="section" id="test">
  <div class="container">
    <h2 class="text-center mb-4">Body Calculators</h2>
    <div class="row g-4">
      <div class="col-lg-6">
        <div class="ttb-panel">
          <h4>Body Shape</h4>
          <div class="mb-3"><label class="form-label" for="measure">Unit</label>
            <select id="measure" class="form-select"><option value="inches">Inches</option><option value="cm">Cm</option></select></div>
          <div class="mb-3"><label class="form-label" for="bust">Bust</label><input type="number" min="0" step="any" id="bust" class="form-control"></div>
          <div class="mb-3"><label class="form-label" for="waist">Waist</label><input type="number" min="0" step="any" id="waist" class="form-control"></div>
          <div class="mb-3"><label class="form-label" for="hip">Hip</label><input type="number" min="0" step="any" id="hip" class="form-control"></div>
          <div class="mb-3"><label class="form-label" for="shoulder">Shoulder</label><input type="number" min="0" step="any" id="shoulder" class="form-control"></div>
          <button type="button" class="btn btn-dark me-2" id="calc-shape">Calculate</button>
          <button type="button" class="btn btn-outline-secondary" id="clear-shape">Clear</button>
          <div id="shape-result" role="status" hidden></div>
        </div>
      </div>
      <div class="col-lg-6">
        <div class="ttb-panel">
          <h4>BMI</h4>
          <div class="mb-3"><label class="form-label" for="weight">Weight (kg)</label><input type="number" min="0" step="any" id="weight" class="form-control"></div>
          <div class="mb-3"><label class="form-label" for="height">Height</label>
            <div class="input-group"><input type="number" min="0" step="any" id="height" class="form-control">
            <select id="height-unit" class="form-select" style="max-width:90px"><option value="m">m</option><option value="cm">cm</option></select></div></div>
          <button type="button" class="btn btn-dark me-2" id="calc-bmi">Calculate</button>
          <button type="button" class="btn btn-outline-secondary" id="clear-bmi">Clear</button>
          <div id="bmi-result" role="status" hidden></div>
        </div>
      </div>
    </div>
  </div>
</section>

    <!-- Body Section End -->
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
   
   
    
<script>

let bustInput = document.getElementById("bust");
let waistInput = document.getElementById("waist");
let hipInput = document.getElementById("hip");
let shoulderInput = document.getElementById("shoulder");
let calculate = document.getElementById("calculateButton");
let clear = document.getElementById("clearButton");
let measureSelect = document.getElementById('measure');


let result;

let heightInput = document.getElementById("height");
let weightInput = document.getElementById("weight");
let calculateButton = document.getElementById("calculate");
let clearButton = document.getElementById("clear"); 
let BMI; 

calculate.addEventListener("click", function(e){
e.preventDefault();
  calculateBodyShape();
});

clear.addEventListener("click", function(){
  bustInput.value = "";
  waistInput.value = "";
  hipInput.value = "";
  shoulderInput.value = "";
});



calculateButton.addEventListener("click", function(e){ 
e.preventDefault();
calculateBMI(); }); 

clearButton.addEventListener("click", function(){ heightInput.value = ""; weightInput.value = ""; });



function calculateBMI() {
var height = parseFloat(heightInput.value); 
var weight = parseFloat(weightInput.value); 
if (isNaN(height) || isNaN(weight)) 
{ 
  alert("Please enter valid numbers for height and weight"); 
  return; 
} 

BMI = weight / (height ** 2); 
if (BMI < 18.5) { 
  alert("Your BMI falls within the underweight range"); 
} 
else if (BMI > 18.5 && BMI < 24.9) {
alert("Your BMI falls within the normal or healthy weight range");
}
else if (BMI > 25 && BMI < 29.9) { 
alert("Your BMI falls within the overweight range");
 }

 else { alert("Your BMI falls within the obese range"); } 
} 




//Body Measurement

 var measureUnit = measureSelect.value;
function calculateBodyShape() {
var bust = parseFloat(bustInput.value);
var waist = parseFloat(waistInput.value);
var hip = parseFloat(hipInput.value);
var shoulder = parseFloat(shoulderInput.value);

if (isNaN(bust) || isNaN(waist) || isNaN(hip) || isNaN(shoulder)) {
  alert("Please enter valid numbers for all measurements");
  return;
}

    if (measureUnit === 'cm') 
    {
      bust = bust / 2.54;
      waist = waist / 2.54;
      hip = hip / 2.54;
      shoulder = shoulder / 2.54;
      }
    else if (measureUnit === 'inches')
     {

      var whr = waist / hip;
      var wbr = waist / bust;
      var shr = shoulder / hip;
    }

if (whr > 0.85 && wbr > 0.85) {
  alert("You have an Apple shape");
} else if (whr < 0.85 && wbr < 0.85) {
  alert("You have a Pear shape");
} else if (whr === 1.0 && wbr === 1.0) {
  alert("You have a Rectangle shape");
} else if (whr < 0.85 && wbr < 0.85 && shr > 1.0) {
  alert("You have an Hourglass shape");
} else if (shr > 1.0) {
  alert("You have an Inverted Triangle shape");
} else {
  alert("Unable to determine body shape");
}
}


</script>
<script src="assets/js/bmi.js"></script>
<script src="assets/js/site.js"></script>
</body>

</html>