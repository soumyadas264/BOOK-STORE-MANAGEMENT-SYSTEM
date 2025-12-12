<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<div class="container-fluid"
	style="height: 5px; background-color: #303f9f"></div>
<div class="container-fluid p-3 bg-light">
	<div class="row">
		<div class="col-md-7 text-warning text-center">
			<h1>
				<i class="fa-solid fa-book "></i>Book Store
			</h1>
		</div>
		<div class="col-md-3 ms-auto">
			<form class="form-inline  my-2 my-lg-0 " action="search.jsp" method="post">
				<input class=" mr-sm-2" type="search" name="ch"
					placeholder="Search" aria-label="Search">
				<button class="btn btn-primary my-2 my-sm-0" type="submit">Search</button>
			</form>
		</div>

		<c:if test="${not empty userobj }">
		
				
			<div class="ms-auto col-md-3 offset-md-10">
			<a  href="checkout.jsp" class="fa-2x "><i class="fas fa-cart-plus  text-primary"></i>Cart</a>
				<a href="login.jsp" class="btn btn-warning text-white"><i
					class="fas fa-user"></i>${userobj.name}</a> 
					<a href="logout"
					class="btn btn-primary text-white"><i class="fas fa-sign-out-alt"></i>Logout</a>
			</div>
		</c:if>
		<c:if test="${empty userobj }">
			<div class="offset-md-10 ">
			<a href="login.jsp" class="btn btn-warning"><i
				class="fas fa-sign-in-alt"></i>Login</a> <a href="register.jsp"
				class="btn btn-primary text-white"><i class="fas fa-user-plus"></i>Register</a>

		</div>
		</c:if>

		
	</div>
</div>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
	<a class="navbar-brand " href="#"></a>
	<button class="navbar-toggler" type="button" data-toggle="collapse"
		data-target="#navbarSupportedContent"
		aria-controls="navbarSupportedContent" aria-expanded="false"
		aria-label="Toggle navigation">
		<span class="navbar-toggler-icon"></span>
	</button>

	<div class="collapse navbar-collapse" id="navbarSupportedContent">
		<ul class="navbar-nav mr-auto">
			<li class="nav-item"><a class="nav-link active" href="index.jsp"><i
					class="fa-solid fa-house"></i>Home <span class="sr-only">(current)</span></a>
			</li>
			<li class="nav-item"><a class="nav-link active"
				href="all_recent_book.jsp"><i class="fa-solid fa-book-open"></i>Recent
					Book</a>
			<li class="nav-item"><a class="nav-link active"
				href="all_new_book.jsp"><i class="fa-solid fa-book-open"></i>New
					Book</a></li>
			<li class="nav-item"><a class="nav-link active"
				href="all_old_book.jsp"><i class="fa-solid fa-book-open"></i>Old
					Book</a></li>
			
		</ul>
		<form class="form-inline  my-2 my-lg-0 ms-auto">

			<a href="setting.jsp" class="btn btn-light  my-2 my-sm-0 "
				type="submit"><i class="fas fa-cog "></i>Setting</a>
			<a href="helpline.jsp" class="btn btn-light my-2 my-sm-0 " type="submit">
				<i class="fa-solid fa-square-phone "></i>Contact Us
			</a>
		</form>

	</div>
</nav>