<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Sell Book</title>
<%@ include file="allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp" />
	</c:if>
	<%@include file="navbar.jsp"%>
	<div class="container">
		<div class="row">
			<div class="col-md-4 offset-md-4">
				<div class="card">
					<div class="card-body">
						<h5 class="text-center text-prime">Sell Old Book</h5>
						
						<c:if test="${not empty succMsg }">
						<p class="text-center text-primary">${succMsg }</p>
						<c:remove var="succMsg" scope="session"/>
						</c:if>
						<c:if test="${not empty failedMsg }">
						<p class="text-center text-primary">${failedMsg}</p>
						<c:remove var="failedMsg" scope="session"/>
						</c:if>
						<form action="add_old_book" method="post" enctype="multipart/form-data">
							<input type="hidden" value="${userobj.email}" name="user">
							<div class="form-group">
								<label for="exampleInputEmail1" class="form-label">Book
									Name</label> <input name="bookname" type="text" class="form-control"
									required="required">

							</div>
							<div class="form-group">
								<label for="exampleInputEmail1" class="form-label">Author
									Name</label> <input name="author" type="text" class="form-control"
									required="required">
							</div>
							<div class="form-group">
								<label for="exampleInputEmail1" class="form-label">Price
								</label> <input name="price" type="number" class="form-control"
									required="required">
							</div>

							<div class="fform-group">
								<label for="exampleFromControlFile1">Upload Photo </label> <input
									name="bimg" type="file" class="form-control-file"
									id="exampleFromControlFile1">
							</div>
							<button type="submit" class="btn btn-primary mt-1">Sell</button>
						</form>

					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>