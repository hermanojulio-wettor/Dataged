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

		<%@ include file="//includes/navbar.jsp"%>

		<div id="page-wrapper">

			<div class="container-fluid">


				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> Auditoria <small>Consulta</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								 ${mensagem}
							</p>
						</div>
					</c:if>

					<div class="col-sm-12">
					
						<c:if test="${!consulta}">
								<h3>Processo: ${processo} <br><small>ID: ${numPro}</small></h3>
								<br>
						</c:if>
							
						<c:if test="${consulta}">
							<form class="form-horizontal" method="post"
								action="sistema?page=auditoria">
								<input type="hidden" name="action" value="consultar">
	
								<p class="breadcrumb-ged">Consulta</p>

								<div class="form-group">
									<label class="col-sm-2 control-label">ID processo:</label>
									<div class="col-sm-2">
										<input type="text" class="form-control" name="id"
											placeholder="ID"> <span
											class="input-group-btn">
										</span>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Local:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm selectpicker"
											name="local">
											<option value="">--</option>
											<c:forEach var="slList" items="${setorLocalList}">
												<option value="${slList.idSL}">${slList.descricao}</option>
											</c:forEach>
										</select>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Usuário:</label>
									<div class="col-sm-4">
										<select class="form-control input-sm selectpicker" name="usuario">
											<option value="">--</option>
											<c:forEach var="list" items="${usuList}">
												<option value="${list.email}">${list.usuario}</option>
											</c:forEach>
										</select>
									</div>
								</div>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">Nota:</label>
									<div class="col-sm-5">
										<input type="text" class="form-control" name="nota"
											placeholder="Nota"> <span
											class="input-group-btn">
										</span>
									</div>
								</div>
								<div class="form-group">
									<div class="col-sm-2">&nbsp;</div>
									<div class="col-sm-4">
										<a href="sistema?page=auditoria&action=listar"><button
												class="btn btn-default" type="submit">Consultar</button> </a>
									</div>
								</div>
							</form>
						</c:if>

						<c:if test="${not empty dadosList}">
							<p class="breadcrumb-ged">Listagem</p>
							<table class="table table-hover">
								<thead>
									<tr>
										<th>Transação</th>
										<th>Nota</th>
										<th>Usuário</th>
										<th>Data/Hora</th>
									</tr>
								</thead>
								<tbody>

									<c:forEach var="dados" items="${dadosList}" varStatus="i">
										<c:choose>
											<c:when test="${i.count % 2 == 0}">
												<c:set var='cor' value='#EEEEEE' />
											</c:when>
											<c:otherwise>
												<c:set var='cor' value='#FFFFFF' />
											</c:otherwise>
										</c:choose>
										<tr style="background: ${cor};">
											<td>${dados.descTransacao}</td>
											<td>${dados.nota}</td>
											<td>${dados.email}</td>
											<td><fmt:formatDate value="${dados.dataTransacao}"
													type="date" pattern="dd/MM/yyyy HH:mm" /></td>
										</tr>
										<tr style="background: ${cor};">
											<td colspan="4">
												<strong>Endereço IP:</strong> ${dados.ipInternet} - ${dados.ipInfor}
											</td>
										</tr>

									</c:forEach>

								</tbody>
							</table>
						</c:if>

						<br>

					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


</body>

</html>
