<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<div class="container-fluid"
  style="height: 5px; background-color: #303f9f"></div>
<div class="container-fluid p-3 bg-light">
	<div class="row">
		<div class="col-md-3 text-warning text-center">
			<h2>
				<i class="fa-solid fa-book "></i>Book Store
			</h2>
		</div>
		
		</div>


		<div class="offset-md-10 ">
			<c:if test="${not empty userobj }">
				<a class="btn btn-primary text-white"><i
					class="fas fa-user"></i>${userobj.name}</a>
				<a data-bs-toggle="modal" data-bs-target="#exampleModal"
					class="btn btn-danger"><i class="fas fa-sign-out-alt"></i>Logout</a>
			</c:if>
			<c:if test="${empty userobj }">
				<a href="../login.jsp" class="btn btn-success"><i
					class="fas fa-sign-in-alt"></i>Login</a>
				<a href="../register.jsp" class="btn btn-primary text-white"><i
					class="fas fa-user-plus"></i>Register</a>
			</c:if>

		</div>
	</div>
</div>

<!-- LOGOUT MODAL -->

<!-- Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel"></h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body text-center">
        <h4>Do You Want Logout</h4>
        <button type="button" class="btn btn-success" data-bs-dismiss="modal">Close</button>
        <a href="../logout" type="button" class="btn btn-danger text-white">Logout</a>
      </div>
      <div class="modal-footer">
        
      </div>
    </div>
  </div>
</div>

<!-- End Logout Modal -->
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
			<li class="nav-item"><a class="nav-link active" href="home.jsp"><i
					class="fa-solid fa-house"></i>Home <span class="sr-only">(current)</span></a>
			</li>

			</form>
	</div>
</nav>