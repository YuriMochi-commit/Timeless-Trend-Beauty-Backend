<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,mycrud.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Women body types - Admin</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.2/font/bootstrap-icons.css">
  <link rel="stylesheet" href="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/css/bootstrap.css">
  <link rel="stylesheet" href="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/adminnav.jspf" %>
<main class="mt-3 p-2">
  <div class="container">
    <h1 class="fs-3 mb-3">Women body types</h1>
<%@ include file="/WEB-INF/jspf/adminmsg.jspf" %>
<%
  fashionDAO dao = new fashionDAO();
  List<womenbodytype> list = dao.getAllwomenbodytype();
%>
    <div class="row g-4">
      <div class="col-lg-5"><div class="card border-0 shadow-sm"><div class="card-body">
        <h2 class="fs-5 mb-3">Add women body type</h2>
        <form action="admin/manage" method="post" enctype="multipart/form-data">
          <input type="hidden" name="kind" value="bodytype"><input type="hidden" name="gender" value="women"><input type="hidden" name="action" value="insert">
          <div class="mb-3"><label class="form-label" for="name">Name</label><input class="form-control" id="name" name="name" required maxlength="100"></div>
          <div class="mb-3"><label class="form-label" for="image">Image</label><input class="form-control" id="image" type="file" name="image" accept="image/*" required></div>
          <button class="btn btn-success" type="submit">Add</button>
        </form>
      </div></div></div>
      <div class="col-lg-7"><div class="card border-0 shadow-sm"><div class="card-body">
        <h2 class="fs-5 mb-3">Women body types</h2>
        <% if (list.isEmpty()) { %><p class="text-muted mb-0">Nothing yet.</p><% } else { %>
        <div class="table-responsive"><table class="table table-bordered align-middle">
          <thead><tr><th>#</th><th>Name</th><th>Image</th><th>Delete</th></tr></thead>
          <tbody>
          <% int n = 1; for (womenbodytype m : list) { %>
            <tr><td><%= n++ %></td><td><%= mycrud.Html.esc(m.getName()) %></td>
              <td><img src="assets/BodyShape/<%= mycrud.Html.esc(m.getImage()) %>" width="80" height="80" style="object-fit:cover" alt=""></td>
              <td><form action="admin/manage" method="post" onsubmit="return confirm('Delete this item?');"><input type="hidden" name="kind" value="bodytype"><input type="hidden" name="gender" value="women"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<%= m.getId() %>"><button class="btn btn-sm btn-danger">Delete</button></form></td></tr>
          <% } %>
          </tbody>
        </table></div>
        <% } %>
      </div></div></div>
    </div>
  </div>
</main>
<script src="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/js/bootstrap.bundle.min.js"></script>

</body>
</html>
