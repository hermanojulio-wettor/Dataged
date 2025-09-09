<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body>

	<div id="wrapper">
		

		<div id="page-wrapper2">

			<div class="container-fluid">

				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<img src="web-files-new/img/timbrado-default.png" width=300>
							<b class="pull-right">Etapa 1/3</b>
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

						<form class="form-horizontal" method="post" id="form-peticionamento"
							action="peticionamento-wettor">
							<input type="hidden" name="action" value="cadastrar2">

							<p class="breadcrumb-ged">Como podemos te ajudar hoje?</p>				
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Assunto/Serviço:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="assunto"
										id="prioridade">
										<option value="">--Selecione--</option>
										<c:forEach var="assunto" items="${assuntoList}">
											<option value="${assunto.idAssunto}">${assunto.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>		
							
							<div class="form-group">
								<div class="col-sm-6">
									<button class="btn btn-success btn-lg" type="submit" id="enviarPeticionamento" >Próximo
										</button>
								</div>
							</div>

							<br>
						</form>
					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<%@ include file="//includes/scriptText.jsp"%>

</body>

</html>
