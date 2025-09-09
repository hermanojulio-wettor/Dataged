<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body>

	<div id="wrapper">		

	<%@ include file="//includes/navbar-processoOnline.jsp"%>

		<div id="page-wrapper2">
			<div class="row">
				<div class="col-lg-12">
					<h3 class="page-header">
						<i class="fa fa-fw fa-file-text-o"></i> Listagem de Processos					
						<a href="${linkPet}" target="_blank" style="margin-left: 10px;"><button class="btn btn-success pull-right"> Cadastrar Peticionamento </button></a>
						<c:if test="${not empty linkPetDois}">
						<a href="${linkPetDois}" target="_blank"><button class="btn btn-success pull-right"> Cadastrar Beneficiário </button></a>
						</c:if>
					</h3>
				</div>
			</div>

			<div class="row">
				<div class="col-lg-12">
					<%@ include file="//views/processoOnlineList.jsp"%>	
				</div>		
			</div>

			<br> <br>


		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->




</body>

</html>
