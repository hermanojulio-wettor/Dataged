<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8" isErrorPage="true"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body style="background: #fff; color: #777;">

	<div class="col-sm-12">

		<div
			style="width: 600px; margin: 0 auto; margin-top: 100px; padding: 20px 20px;"
			class="jumbotron">
			<h1><i class="fa fa-angle-double-right" aria-hidden="true"></i></h1>
			<%-- <small><%=exception%></small> --%>
			<hr>
			<p style="font-size: 12px;">Ops: Não foi possível processar sua
				solicitação, motivo(os):</p>
			<ul style="font-weight: bold; font-size: 16px;">
				<li>Sessão finalizada</li>
			</ul>
			<br>
			<a href="/dataged/index.jsp" class="btn btn-default btn-sm">Iniciar nova
				sessão</a>
		</div>
	</div>
	<!-- /#wrapper -->

</body>

</html>