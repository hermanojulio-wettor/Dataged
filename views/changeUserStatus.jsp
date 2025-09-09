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

<body style="background: #fff; color: #777;">

	<div class="col-sm-12">

		<c:if test="${not empty mensagem}">
			<div class="alerta animated bounceInRight">
				<p class="alerta-fechar text-right">×</p>
				<p class="alerta-mensagem">
					<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
					${mensagem}
				</p>
			</div>
		</c:if>

		<div
			style="width: 800px; margin: 0 auto; margin-top: 100px; padding: 20px 20px;"
			class="jumbotron">
			<h4>
				<i class="fa fa-exclamation-triangle" aria-hidden="true"></i> &nbsp; Área
				restrita
			</h4>
			
			<hr>

			<form class="form-horizontal" method="post" action="changeuserstatus">
				<input type="hidden" name="find" value="true">
					<input type="text" name="matricula" placeholder="Digite o número"
					class="form-control input-sm" style="width: 300px; float: left;"> <br>

				<button class="btn btn-default btn-sm" type="submit" style="float: left; margin-top: -18px; margin-left: 10px;">Pesquisar</button>

			</form>

			<br> 
			
			<hr>
			
			<c:if test="${usuario.usuario == null}">
				<p>Nenhum resultado encontrado.</p>
			</c:if>
			
			<c:if test="${usuario.usuario != null}">
			<div style="margin: 10px 10px; padding: 20px 20px; border: 1px dashed #ccc;">
				<p><label>Nome: </label> ${usuario.usuario}</p>
				<p><label>Email: </label> ${usuario.email}</p>
				<p><label>CPF: </label> ${usuario.cpfCnpj}</p>
				<p><label>Matricula: </label> ${usuario.matricula}</p>
				<p><label>Status: </label> 
					<c:if test="${usuario.status == 0}"><b style="color: #e08d8d;">Inativo</b></c:if>
					<c:if test="${usuario.status == 1}"><b style="color: #5ebb6a;">Ativo</b></c:if>
				</p>
				<form class="form-horizontal" method="post" id="form-assunto"
					action="changeuserstatus">
					<input type="hidden" name="changeStatus" value="${usuario.status}"> 
					<input type="hidden" name="user" value="${usuario.idUsuario}"> 
					<input type="hidden" name="matricula" value="${usuario.matricula}"> 
					
					<button class="btn btn-default btn-sm" type="submit">Alterar status</button>
				</form>
				<br>
			</div>
			</c:if>
			
			<hr>
		</div>
	</div>
	<!-- /#wrapper -->

</body>

</html>