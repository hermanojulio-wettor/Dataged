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
							<i class="fa fa-fw fa-bullhorn"></i> Prazo em Lote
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
					
					<form class="form-horizontal" method="post"
							action="sistema?page=lote" id="form-despacharProc">
							<input type="hidden" name="action" value="salvarPrazoLote">
							

							<p class="breadcrumb-ged">Dados para prazo</p>

							<div class="form-horizontal">

								<div class="form-group">
									<label class="col-sm-3 control-label">Documento(os)
										Selecionado(os):</label>
									<div class="col-sm-5">
										<c:forEach var="procList" items="${loteProcessosList}">
											<label class="control-label">${procList.numero}</label><br>
											
											<%-- <input type="hidden" name="loteProcessos" value="${procList.numPro}"> --%>
											
											<input type="hidden" name="numPro" value="${procList.numPro}"> 
											<input type="hidden" name="processo" value="${procList.numero}"> 
											<input type="hidden" name="idTrami" value="${procList.idGedTramita}"> 
											<input type="hidden" name="sequencial" value="${procList.sequencial}">
											
										</c:forEach>
									</div>
								</div>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">Prazos:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="fase">
											<c:if test="${not empty codigoFase}">
												<option value="${codigoFase}">${descricaoFase}</option>
											</c:if>
											<option value="0">--</option>
											<c:forEach var="fases" items="${faseList}">
												<option value="${fases.codFase}">${fases.descricao}</option>
											</c:forEach>
										</select>
									</div>
								</div>

								<!-- Modal -->
								<div class="modal fade" id="setarPrazo" tabindex="-1"
									role="dialog" aria-labelledby="myModalLabel">
									<div class="modal-dialog" role="document">
										<div class="modal-content">

											<script type="text/javascript">
												$(document).ready(function() {
													$('.btnSalvarCadastro').click(function() {
														$(this).hide();
														//$(this).attr('type','button');
														$('#textoConfirme').html('Salvando...');
													});
												});
											</script>

											<div class="modal-header">
												<button type="button" class="close" data-dismiss="modal"
													aria-label="Close">
													<span aria-hidden="true">&times;</span>
												</button>
												<h4 class="modal-title" id="myModalLabel">
													<span class="fa fa-save"></span> Confirmação
												</h4>
											</div>

											<div class="modal-body form-horizontal" id="textoConfirme">Confirma
												o prazo para os documentos selecionados?</div>

											<div class="modal-footer">
												<button type="button" class="btn btn-default btn-sm"
													data-dismiss="modal">Cancelar</button>
												&nbsp&nbsp|&nbsp
												<button class="btn btn-success btn-sm btnSalvarCadastro"
													type="submit">Confirmo o prazo</button>
											</div>

										</div>
									</div>
								</div>
								
								<a class="btn btn-primary" 
									data-toggle="modal" data-target="#setarPrazo">
									<i class="fa fa-send"></i> &nbsp Setar Prazo
								</a>

							</div>
						</form>
					</div>
					<div class="clearfix"></div>
					<br> <br> <br>
				</div>
			</div>
			<!-- /.container-fluid -->
		</div>
		<!-- /#page-wrapper -->
	</div>
	<!-- /#wrapper -->
</body>

</html>
