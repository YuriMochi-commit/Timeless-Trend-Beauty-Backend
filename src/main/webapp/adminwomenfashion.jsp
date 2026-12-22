<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,mycrud.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Women fashion - Admin</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.2/font/bootstrap-icons.css">
  <link rel="stylesheet" href="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/css/bootstrap.css">
  <link rel="stylesheet" href="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/css/style.css">
</head>
<body>
<%@ include file="/WEB-INF/jspf/adminnav.jspf" %>
<main class="mt-3 p-2">
  <div class="container">
    <h1 class="fs-3 mb-3">Women fashion</h1>
<%@ include file="/WEB-INF/jspf/adminmsg.jspf" %>
<%
  fashionDAO dao = new fashionDAO();
  womenfashion edit = null;
  String editId = request.getParameter("edit");
  if (editId != null) {
    try { edit = dao.getwomenfashion(Integer.parseInt(editId)); } catch (NumberFormatException e) { edit = null; }
    if (edit != null && edit.getFid() == 0) edit = null;
  }
  List<womenfashion> list = dao.getwomenfashion();
%>
    <div class="row g-4">
      <div class="col-lg-5">
        <div class="card border-0 shadow-sm"><div class="card-body">
          <h2 class="fs-5 mb-3"><%= edit == null ? "Add women fashion set" : "Edit set #" + edit.getFid() %></h2>
          <form action="admin/manage" method="post" enctype="multipart/form-data">
            <input type="hidden" name="kind" value="fashion"><input type="hidden" name="gender" value="women">
            <input type="hidden" name="action" value="<%= edit == null ? "insert" : "update" %>">
            <% if (edit != null) { %><input type="hidden" name="id" value="<%= edit.getFid() %>"><% } %>
        <div class="mb-2"><label class="form-label">Name 1</label><input class="form-control" name="f1name" required maxlength="100" value="<%= mycrud.Html.esc(edit == null ? "" : edit.getF1name()) %>"></div>
        <div class="mb-3"><label class="form-label">Image 1</label><input class="form-control" type="file" name="f1image" accept="image/*"<%= edit == null ? " required" : "" %>></div>
        <div class="mb-2"><label class="form-label">Name 2</label><input class="form-control" name="f2name" required maxlength="100" value="<%= mycrud.Html.esc(edit == null ? "" : edit.getF2name()) %>"></div>
        <div class="mb-3"><label class="form-label">Image 2</label><input class="form-control" type="file" name="f2image" accept="image/*"<%= edit == null ? " required" : "" %>></div>
        <div class="mb-2"><label class="form-label">Name 3</label><input class="form-control" name="f3name" required maxlength="100" value="<%= mycrud.Html.esc(edit == null ? "" : edit.getF3name()) %>"></div>
        <div class="mb-3"><label class="form-label">Image 3</label><input class="form-control" type="file" name="f3image" accept="image/*"<%= edit == null ? " required" : "" %>></div>
        <div class="mb-2"><label class="form-label">Name 4</label><input class="form-control" name="f4name" required maxlength="100" value="<%= mycrud.Html.esc(edit == null ? "" : edit.getF4name()) %>"></div>
        <div class="mb-3"><label class="form-label">Image 4</label><input class="form-control" type="file" name="f4image" accept="image/*"<%= edit == null ? " required" : "" %>></div>
        <div class="mb-2"><label class="form-label">Name 5</label><input class="form-control" name="f5name" required maxlength="100" value="<%= mycrud.Html.esc(edit == null ? "" : edit.getF5name()) %>"></div>
        <div class="mb-3"><label class="form-label">Image 5</label><input class="form-control" type="file" name="f5image" accept="image/*"<%= edit == null ? " required" : "" %>></div>
        <div class="mb-2"><label class="form-label">Name 6</label><input class="form-control" name="f6name" required maxlength="100" value="<%= mycrud.Html.esc(edit == null ? "" : edit.getF6name()) %>"></div>
        <div class="mb-3"><label class="form-label">Image 6</label><input class="form-control" type="file" name="f6image" accept="image/*"<%= edit == null ? " required" : "" %>></div>
        <button class="btn btn-success" type="submit"><%= edit == null ? "Add" : "Save changes" %></button>
            <% if (edit != null) { %><a class="btn btn-link" href="adminwomenfashion.jsp">Cancel</a><% } else { %><% } %>
            <% if (edit != null) { %><div class="form-text">Leave an image empty to keep the current one.</div><% } %>
          </form>
        </div></div>
      </div>
      <div class="col-lg-7">
        <div class="card border-0 shadow-sm"><div class="card-body">
          <h2 class="fs-5 mb-3">Women fashion</h2>
          <% if (list.isEmpty()) { %><p class="text-muted mb-0">Nothing yet.</p><% } else { %>
          <div class="table-responsive"><table class="table table-bordered align-middle">
            <thead><tr><th>Set</th><th>Name</th><th>Image</th><th>Actions</th></tr></thead>
            <tbody>
            <% for (womenfashion m : list) { %>
          <tr><td><%= m.getFid() %></td><td><%= mycrud.Html.esc(m.getF1name()) %></td><td><img src="assets/fashionImg/womenfashion/<%= mycrud.Html.esc(m.getF1img()) %>" width="80" height="80" style="object-fit:cover" alt=""></td>
          <td rowspan="6" class="text-nowrap"><a class="btn btn-sm btn-primary mb-1" href="adminwomenfashion.jsp?edit=<%= m.getFid() %>">Edit</a><form action="admin/manage" method="post" onsubmit="return confirm('Delete this item?');"><input type="hidden" name="kind" value="fashion"><input type="hidden" name="gender" value="women"><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<%= m.getFid() %>"><button class="btn btn-sm btn-danger">Delete set</button></form></td></tr>
          <tr><td><%= m.getFid() %></td><td><%= mycrud.Html.esc(m.getF2name()) %></td><td><img src="assets/fashionImg/womenfashion/<%= mycrud.Html.esc(m.getF2img()) %>" width="80" height="80" style="object-fit:cover" alt=""></td>
          </tr>
          <tr><td><%= m.getFid() %></td><td><%= mycrud.Html.esc(m.getF3name()) %></td><td><img src="assets/fashionImg/womenfashion/<%= mycrud.Html.esc(m.getF3img()) %>" width="80" height="80" style="object-fit:cover" alt=""></td>
          </tr>
          <tr><td><%= m.getFid() %></td><td><%= mycrud.Html.esc(m.getF4name()) %></td><td><img src="assets/fashionImg/womenfashion/<%= mycrud.Html.esc(m.getF4img()) %>" width="80" height="80" style="object-fit:cover" alt=""></td>
          </tr>
          <tr><td><%= m.getFid() %></td><td><%= mycrud.Html.esc(m.getF5name()) %></td><td><img src="assets/fashionImg/womenfashion/<%= mycrud.Html.esc(m.getF5img()) %>" width="80" height="80" style="object-fit:cover" alt=""></td>
          </tr>
          <tr><td><%= m.getFid() %></td><td><%= mycrud.Html.esc(m.getF6name()) %></td><td><img src="assets/fashionImg/womenfashion/<%= mycrud.Html.esc(m.getF6img()) %>" width="80" height="80" style="object-fit:cover" alt=""></td>
          </tr>
          <% } %>
            </tbody>
          </table></div>
          <% } %>
        </div></div>
      </div>
    </div>
  </div>
</main>
<script src="assets/Admin%20Dashboard/Admin%20Dashboard/simple-admin-dashboard-master/js/bootstrap.bundle.min.js"></script>

</body>
</html>
