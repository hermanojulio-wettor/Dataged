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
							<i class="fa fa-fw fa-inbox"></i> Assunto <small>Atualização</small>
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

						<form class="form-horizontal" method="post" id="form-assunto"
							action="sistema?page=assunto">
							<input type="hidden" name="action" value="atualizar"> <input
								type="hidden" name="registro" value="${dados.idAssunto}">

							<p class="breadcrumb-ged">Dados do cadastro</p>

							<div class="form-group">
								<label class="col-sm-3 control-label">STATUS:</label>
								<div class="col-sm-9">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${dados.status eq 1}">
												<input type="checkbox" name="status" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
											<c:when test="${dados.status eq 0}">
												<input type="checkbox" name="status"
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
										</c:choose>
										<label class="onoffswitch-label" for="myonoffswitch">
											<span class="onoffswitch-inner"></span> <span
											class="onoffswitch-switch"></span>
										</label>
									</div>
								</div>
							</div>
							
							<div class="form-group">
									<label class="col-sm-3 control-label">Peticionamento eletrônico:</label>
									<div class="col-sm-9">
										<div class="onoffswitch">
											<c:choose>
												<c:when test="${dados.petEletro eq 1}">
													<input type="checkbox" name="petEletro" CHECKED
														class="onoffswitch-checkbox" id="myonoffswitchpet">
												</c:when>
												<c:when test="${dados.petEletro eq 0}">
													<input type="checkbox" name="petEletro"
														class="onoffswitch-checkbox" id="myonoffswitchpet">
												</c:when>
											</c:choose>
											<label class="onoffswitch-label" for="myonoffswitchpet">
												<span class="onoffswitch-inner"></span> <span
												class="onoffswitch-switch"></span>
											</label>
										</div>
									</div>
								</div>

							<div class="form-group">
								<label class="col-sm-3 control-label">Descrição:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao"
										style='text-transform: uppercase'
										class="form-control input-sm" value="${dados.descricao}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-3 control-label">Fluxo:</label> 
								<div class="col-sm-5">
								<select class="form-control input-sm selectpicker"
									multiple="multiple" title="Selecione um ou mais setores"
									name="fluxo" id="fluxo" data-live-search="true">
									<c:forEach var="slList" items="${dadosList}">
										<option value="${slList.idSL}">${slList.descricao}</option>
									</c:forEach>
								</select>
								</div>
								<script type="text/javascript">
									var myChoices = new Array();
									const picker = $('#fluxo');
	
									picker.on('loaded.bs.select', selectedFirst);
									picker.on('change.bs.select', selectedFirst);
	
									function selectedFirst () {
									  $(this).find('option:selected').prependTo(this);
									  $(this).selectpicker('refresh');
									};
								</script>
								<script type="text/javascript">
									$('#fluxo').on('changed.bs.select', function(e, clickedIndex, isSelected, previousValue) {
									  var selected = document.getElementById("fluxo").options[clickedIndex].value;
									  if (myChoices.indexOf(selected) == -1) {
									    myChoices.push(selected);
									  } else {
									    myChoices.splice(myChoices.indexOf(selected), 1);
									  }
									  console.log(myChoices);
									});
								</script>
								<script>
									$('select[name=fluxo]').val([${dados.fluxo}]);
									$('#fluxo').selectpicker('refresh');
								</script> 
								<%-- <div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="fluxo" class="form-control input-sm" id="fluxoDocNumbersFluxo"
										value="${dados.fluxo}">
								</div>
								
								<a href="#" class="btn btn-sm btn-default"
									id="btnMostrarSetoresFluxo">Mostrar setores</a>
									
								<a href="#" class="btn btn-sm btn-default"
									id="btnEsconderSetoresFluxo" style="display: none;">Ocultar setores</a>

								 <script>									
									
									 $(document).on('click', '#btnMostrarSetoresFluxo', function() {												
												$('#btnMostrarSetoresFluxo').hide();
												$('#btnEsconderSetoresFluxo').show();
												$('#setoresViewFluxo').show();
									});
									
									$(document).on('click', '#btnEsconderSetoresFluxo', function() {
												$('#btnEsconderSetoresFluxo').hide();
												$('#btnMostrarSetoresFluxo').show();
												$('#setoresViewFluxo').hide();
									});
									
									$(document).on('input', '#buscarSetorFluxo', function() {
										var bla = $('#buscarSetorFluxo').val();
										if (bla === ''){
											$('[id$=-f]:hidden').show();
										} else {
											$('[id$=-f]:not([data-description*='+bla+' i])').hide();
											$('[data-description*='+bla+' i][id$=-f]').show();
										}
									});
 									
								
								</script> --%>
								
							</div>
							
							<div class="form-group" style="display: none;" id="setoresViewFluxo">
								<label class="col-sm-3 control-label">Filtrar setores:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										class="form-control input-sm" id="buscarSetorFluxo">
								</div>
								<div class="col-sm-9 col-sm-offset-3" style="background: #eee;">
									<c:forEach var="list" items="${dadosList}">
										<div class="btn btn-xs btn-default"
											style="float: left; margin: 5px 5px;" data-value="${list.idSL}" id="${list.idSL}-f"
											data-description="${list.descricao}">${list.descricao} &nbsp</div>

										<script>
											$(document).on('click', '#${list.idSL}-f', function() {
												
												$value = $('#fluxoDocNumbersFluxo').val();
												
												$newValue = $value +", "+ $(this).data('value');
												
												$('#fluxoDocNumbersFluxo').attr('value', $newValue);
														
											});
										</script>

									</c:forEach>
								</div>
							</div>
							
							
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Protocolo Atual:</label>
								<div class="col-sm-5">
									<input type="number" style='text-transform: uppercase'
										name="numProtocolo" class="form-control input-sm"
										value="${dados.numProtocolo}">
								</div>
							</div>
							
							
							
							
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Assunto por setor:</label>
								<div class="col-sm-7">
									<input type="text" style='text-transform: uppercase'
										name="assuntoSetor" class="form-control input-sm"
										value="${dados.assuntoSetor}" id="fluxoDocNumbers">
								</div>

								<a href="#" class="btn btn-sm btn-default"
									id="btnMostrarSetores">Mostrar setores</a>
									
								<a href="#" class="btn btn-sm btn-default"
									id="btnEsconderSetores" style="display: none;">Ocultar setores</a>

								 <script>									
									
									 $(document).on('click', '#btnMostrarSetores', function() {												
												$('#btnMostrarSetores').hide();
												$('#btnEsconderSetores').show();
												$('#setoresView').show();
									});
									
									$(document).on('click', '#btnEsconderSetores', function() {
												$('#btnEsconderSetores').hide();
												$('#btnMostrarSetores').show();
												$('#setoresView').hide();
									});
									
									$(document).on('input', '#buscarSetorAssunto', function() {
										var bla = $('#buscarSetorAssunto').val();
										if (bla === ''){
											$('[id$=-a]:hidden').show();
										} else {
											$('[id$=-a]:not([data-description*='+bla+' i])').hide();
											$('[data-description*='+bla+' i][id$=-a]').show();
										}
									});
 									
								
								</script> 

							</div>
							
							
							<div class="form-group" style="display: none;" id="setoresView">
								<label class="col-sm-3 control-label">Filtrar setores:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										class="form-control input-sm" id="buscarSetorAssunto">
								</div>
								<div class="col-sm-9 col-sm-offset-3" style="background: #eee;">
									<c:forEach var="list" items="${dadosList}">
										<div class="btn btn-xs btn-default"
											style="float: left; margin: 5px 5px;" data-value="${list.idSL}" 
											data-description="${list.descricao}"id="${list.idSL}-a">${list.descricao} &nbsp</div>

										<script>
											$(document).on('click', '#${list.idSL}-a', function() {
												
												$value = $('#fluxoDocNumbers').val();
												
												$newValue = $value +", "+ $(this).data('value');
												
												$('#fluxoDocNumbers').attr('value', $newValue);
														
											});
										</script>

									</c:forEach>
								</div>
							</div>
							
							
							
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Assunto setor consulta:</label>
								<div class="col-sm-7">
									<input type="text" style='text-transform: uppercase'
										name="assuntoSetorConsulta" class="form-control input-sm"
										value="${dados.assuntoSetorConsulta}" id="fluxoDocNumbersConsulta">
								</div>

								<a href="#" class="btn btn-sm btn-default"
									id="btnMostrarSetoresConsulta">Mostrar setores</a>
									
								<a href="#" class="btn btn-sm btn-default"
									id="btnEsconderSetoresConsulta" style="display: none;">Ocultar setores</a>

								 <script>
									$(document).on('click', '#btnMostrarSetoresConsulta', function() {
												$('#btnMostrarSetoresConsulta').hide();
												$('#btnEsconderSetoresConsulta').show();
												$('#setoresViewConsulta').show();
									});
									$(document).on('click', '#btnEsconderSetoresConsulta', function() {
												$('#btnEsconderSetoresConsulta').hide();
												$('#btnMostrarSetoresConsulta').show();
												$('#setoresViewConsulta').hide();
									});
									$(document).on('input', '#buscarSetorConsulta', function() {
										var bla = $('#buscarSetorConsulta').val();
										if (bla === ''){
											$('[id$=-c]:hidden').show();
										} else {
											$('[id$=-c]:not([data-description*='+bla+' i])').hide();
											$('[data-description*='+bla+' i][id$=-c]').show();
										}
									});
								</script> 

							</div>
							
							
							<div class="form-group" style="display: none;" id="setoresViewConsulta">
								<label class="col-sm-3 control-label">Filtrar setores:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										class="form-control input-sm" id="buscarSetorConsulta">
								</div>
								<div class="col-sm-9 col-sm-offset-3" style="background: #eee;">
									<c:forEach var="list" items="${dadosList}">
										<div class="btn btn-xs btn-default"
											style="float: left; margin: 5px 5px;" data-value="${list.idSL}" 
											data-description="${list.descricao}"id="${list.idSL}-c">${list.descricao} &nbsp</div>

										<script>
											$(document).on('click', '#${list.idSL}-c', function() {
												
												$value = $('#fluxoDocNumbersConsulta').val();
												
												$newValue = $value +", "+ $(this).data('value');
												
												$('#fluxoDocNumbersConsulta').attr('value', $newValue);
														
											});
										</script>

									</c:forEach>
								</div>
							</div>
							
							
							
							

							<hr>
							<div class="form-group">
							<label class="col-sm-3 control-label">&nbsp;</label>
								<div class="col-sm-6">
									<button class="btn btn-success btn-sm" type="submit">Atualizar
										Assunto</button>
								</div>
							</div>

						</form>

						<br>
						<hr>
						<div class="col-sm-12">
						<h4 class="modal-title" id="myModalLabel">Fluxo do assunto</h4>
							<div class="row">
								<div class="col-sm-12">
							
									<div class="flux-box">
							
										<c:forEach var="dados" items="${dadosListFluxo}">
							
											<div class="flux-ini-2">
												<p class="text-center">
													<b>${dados.descricao}</b>&nbsp
												</p>
												<p class="text-center">
													<small>#${dados.idSL}</small>
												</p>
											</div>
											<i class="fa fa-long-arrow-right seta-2"></i>
							
										</c:forEach>
							
									</div>
							
								</div>
							</div>
						
						</div>
						
						
						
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
