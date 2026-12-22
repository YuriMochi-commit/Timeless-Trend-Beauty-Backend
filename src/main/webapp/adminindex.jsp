<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,mycrud.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dashboard - Admin</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.2/font/bootstrap-icons.css">
  <link rel="stylesheet" href="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/css/bootstrap.css">
  <link rel="stylesheet" href="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/adminnav.jspf" %>
<main class="mt-3 p-2">
  <div class="container">
    <h1 class="fs-3 mb-3">Dashboard</h1>
<%@ include file="/WEB-INF/jspf/adminmsg.jspf" %>
<%
  signupDAO udao = new signupDAO();
  List<signup> users = udao.getAllsignup();
%>
    <div class="row g-3 mb-4">
      <div class="col-md-3"><a class="card border-0 shadow-sm text-decoration-none" href="adminmenfashion.jsp"><div class="card-body"><i class="bi bi-person fs-3"></i><div>Men fashion</div></div></a></div>
      <div class="col-md-3"><a class="card border-0 shadow-sm text-decoration-none" href="adminwomenfashion.jsp"><div class="card-body"><i class="bi bi-person-heart fs-3"></i><div>Women fashion</div></div></a></div>
      <div class="col-md-3"><a class="card border-0 shadow-sm text-decoration-none" href="adminmenbodyshapeinsert.jsp"><div class="card-body"><i class="bi bi-intersect fs-3"></i><div>Men body types</div></div></a></div>
      <div class="col-md-3"><a class="card border-0 shadow-sm text-decoration-none" href="adminwomenbodyshapeinsert.jsp"><div class="card-body"><i class="bi bi-intersect fs-3"></i><div>Women body types</div></div></a></div>
    </div>
    <div class="card border-0 shadow-sm"><div class="card-body">
      <h2 class="fs-5 mb-3">Registered users (<%= users.size() %>)</h2>
      <div class="table-responsive"><table class="table table-striped">
        <thead><tr><th>ID</th><th>Name</th><th>Email</th></tr></thead>
        <tbody>
        <% for (signup u : users) { %><tr><td><%= u.getId() %></td><td><%= mycrud.Html.esc(u.getName()) %></td><td><%= mycrud.Html.esc(u.getEmail()) %></td></tr><% } %>
        </tbody>
      </table></div>
    </div></div>
  </div>
</main>
<script src="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/js/bootstrap.bundle.min.js"></script>

</body>
</html>
