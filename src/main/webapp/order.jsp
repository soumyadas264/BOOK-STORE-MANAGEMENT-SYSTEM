<%@page import="com.entity.User"%>
<%@page import="com.entity.Book_Order"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="java.util.List"%>
<%@page import="com.DAO.BookOrderImpl"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Order</title>
<%@ include file="allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<%@include file="navbar.jsp"%>

	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>

	<div class="container">

		<div class="container">
			<h2 class="text-center text-primary">Your Order</h2>
			<table class="table table-striped mt-3">
				<thead class="bg-primary text-white">
					<tr>
						<th>Order Id</th>
						<th>Name</th>
						<th>Book Name</th>
						<th>Author</th>
						<th>Price</th>
						<th>Payment Type</th>
					</tr>
				</thead>
				<tbody>
					<%
					User u = (User) session.getAttribute("userobj");
					BookOrderImpl dao = new BookOrderImpl(DBConnect.getConn());
					List<Book_Order> blist = dao.getBook(u.getEmail());
					for (Book_Order b : blist) {
					%>
					<tr>
						<th scope="row"><%=b.getOrderId()%>
						<td><%=b.getUserName()%></td>
						<td><%=b.getBookName()%></td>
						<td><%=b.getAuthor()%></td>
						<td><%=b.getPrice()%></td>
						<td><%=b.getPaymentType()%></td>
					</tr>
					<%
					}
					%>


				</tbody>
			</table>
		</div>
	</div>
</body>
</html>