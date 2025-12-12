<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>	
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin: Add_Books</title>
<%@ include file="allCss.jsp"%>
</head>
<body style="background-color: #f0f2f2;">
	<%@ include file="navbar.jsp"%>
	<c:if test="${empty userobj }">
	<c:redirect url="../login.jsp" />
	</c:if>
	<div class="container">
		<div class="row p-1">
			<div class="col-md-4 offset-md-4">
				<div class="card">
					<div class="card-body  ">
						<h4 class="text-center">Add Books</h4>
						
						<c:if test="${not empty succMsg }">
						<p class="text-center text-success">${succMsg}</p>
						<c:remove var="succMsg" scope="session" />
						</c:if>
						<c:if test="${not empty failedMsg }">
						<p class="text-center text-danger">${failedMsg}</p>
						<c:remove var="failedMsg" scope="session" />
						</c:if>
						
						<form action="../add_books" method="post"
							enctype="multipart/form-data">

							<div class="form-group">
								<label for="exampleInputEmail1" class="form-label">Book
									Name</label> <input name="bookname" type="text" class="form-control"
									required="required" >

							</div>
							<div class="form-group">
								<label for="exampleInputEmail1" class="form-label">Author
									Name</label> <input name="author" type="text" class="form-control"
									required="required" >
							</div>
							<div class="form-group">
								<label for="exampleInputEmail1" class="form-label">Price
								</label> <input name="price" type="number" class="form-control" required="required"
									>
							</div>
							<div class="form-group">
								<label for="inputState">Book Categories </label> <select
									id="inputState" name="categories" class="form-control">
									<option selected>---selected---</option>
									<option value="New">New Book</option>
								</select>
							</div>
							<div class="form-group">
								<label for="inputState">Book Status </label> <select 
									id="inputState" name="status" class="form-control">
									<option selected>---selected---</option>
									<option value="Active">Active</option>
									<option value="Inactive">Inactive</option>
								</select>
							</div>
							<div class="fform-group">
								<label for="exampleFromControlFile1">Upload Photo </label> <input
									name="bimg" type="file" class="form-control-file"
									id="exampleFromControlFile1">
							</div>
							<button type="submit" class="btn btn-primary mt-1">Add</button>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
<div style="margin-top: 170px">
	<%@include file="footer.jsp" %>
	</div>
</body>
</html>
