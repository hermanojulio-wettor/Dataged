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
							<i class="fa fa-fw fa-check"></i> Perfil <small>Atualização</small>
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

					<div class="col-sm-12 form-horizontal">

						<p class="breadcrumb-ged">Dados do Perfil</p>

						<div class="form-group">
							<label class="col-sm-2 control-label">Descrição:</label>
							<div class="col-sm-5">
								<label class="control-label">${perfil.descricao}</label>
							</div>
						</div>

						<p class="breadcrumb-ged">Permissões do Perfil</p>


						<ul class="nav nav-tabs" role="tablist">

							<li role="presentation" class="active"><a href="#ferramentas"
								aria-controls="ferramentas" role="tab" data-toggle="tab">Ferramentas</a></li>
								
							<li role="presentation"><a href="#fluxo"
								aria-controls="fluxo" role="tab" data-toggle="tab">Fluxo</a></li>

							<li role="presentation"><a href="#consulta"
								aria-controls="consulta" role="tab" data-toggle="tab">Consulta</a>
							</li>

							<li role="presentation"><a href="#cadastro"
								aria-controls="cadastro" role="tab" data-toggle="tab">Cadastro</a>
							</li>

							<li role="presentation"><a href="#manutencao"
								aria-controls="manutencao" role="tab" data-toggle="tab">Manutenção</a>
							</li>

							<li role="presentation"><a href="#utilitarios"
								aria-controls="utilitarios" role="tab" data-toggle="tab">Utilitários</a>
							</li>

							<li role="presentation"><a href="#acoes"
								aria-controls="acoes" role="tab" data-toggle="tab">Ações</a></li>
								
							<li role="presentation"><a href="#abas"
								aria-controls="abas" role="tab" data-toggle="tab">Abas</a></li>
								
							<li role="presentation"><a href="#certidao"
								aria-controls="certidao" role="tab" data-toggle="tab">Certidão</a></li>
							<li role="presentation"><a href="#consultaJurisprudencia"
								aria-controls="consultaJurisprudencia" role="tab" data-toggle="tab">Consulta Jurisprudência</a></li>

						</ul>

						<div class="tab-content">
							
							<div role="tabpanel" class="tab-pane fade in active" id="ferramentas">

								<p class="breadcrumb-ged text-center"><b>Caixa de ferramentas</b></p>
								<br>
								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 7}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>

							</div>
							
							
							<div role="tabpanel" class="tab-pane fade" id="fluxo">

								<p class="breadcrumb-ged text-center"><b>Fluxo de documentos</b></p>
								<br>
								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 1}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>

							</div>


							<div role="tabpanel" class="tab-pane fade" id="consulta">
								<p class="breadcrumb-ged text-center"><b>Consultas</b></p>
								<br>

								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 2}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>									
										</c:if>
								</c:forEach>

							</div>


							<div role="tabpanel" class="tab-pane fade" id="cadastro">
								<p class="breadcrumb-ged text-center"><b>Cadastros</b></p>
								<br>

								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 3}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>

							</div>


							<div role="tabpanel" class="tab-pane fade" id="manutencao">
								<p class="breadcrumb-ged text-center"><b>Manutenção</b></p>
								<br>

								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 4}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>

							</div>


							<div role="tabpanel" class="tab-pane fade" id="utilitarios">
								<p class="breadcrumb-ged text-center"><b>Utilitários</b></p>
								<br>

								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 5}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>

							</div>


							<div role="tabpanel" class="tab-pane fade" id="acoes">
								<p class="breadcrumb-ged text-center"><b>Botões de ações</b></p>
								<br>

								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 8}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>

							</div>
							
							
						
						<div role="tabpanel" class="tab-pane fade" id="abas">
								<p class="breadcrumb-ged text-center"><b>Abas de visualização</b></p>
								<br>

								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 9}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>

							</div>
							
							
							
						<div role="tabpanel" class="tab-pane fade" id="certidao">
								<p class="breadcrumb-ged text-center"><b>Certidão</b></p>
								<br>

								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 10}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>

							</div>
							
							<div role="tabpanel" class="tab-pane fade" id="consultaJurisprudencia">
								<p class="breadcrumb-ged text-center"><b>Consulta Jurisprudência</b></p>
								<br>
								<c:forEach var="dados" items="${link}">
									<c:if test="${dados.menuRaiz == 11}">
										<div class="form-group">
											<label class="col-sm-6 control-label" style="margin-top: -3px;">${dados.descricao}:</label>
											<div class="col-sm-2">
												<div class="onoffswitch">
													<c:choose>
														<c:when test="${dados.status eq 1}">
															<input type="checkbox" name="status" CHECKED
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
														<c:when test="${dados.status eq 0}">
															<input type="checkbox" name="status"
																class="onoffswitch-checkbox" data-value="${dados.id}"
																id="myonoffswitch_${dados.id}">
														</c:when>
													</c:choose>
													<label class="onoffswitch-label"
														for="myonoffswitch_${dados.id}"> <span
														class="onoffswitch-inner"></span> <span
														class="onoffswitch-switch"></span>
													</label>
												</div>
											</div>
											<div class="col-sm-4 retornoPermissao_${dados.id}"
												style="padding-top: 5px; color: green; font-size: 16px; display: none;"></div>
										</div>
										<script>
										$(document).ready(function() {
											$(document).on('click', '#myonoffswitch_${dados.id}', function() {
												$varPermissao = $(this).data('value');
												$varChecked = $("#myonoffswitch_${dados.id}").is(":checked");
												$status = 0;
												if ($varChecked) {
													$status = 1
												}
												$.ajax({
													url : 'ajax',
													data : {
														perfil : "${perfil.id}",
														permissao : $varPermissao,
														status : $status
													},
													success : function(dados) {
														$('.retornoPermissao_${dados.id}').fadeIn("slow");
														$('.retornoPermissao_${dados.id}').html(dados);
														$('.retornoPermissao_${dados.id}').delay(3000).fadeOut("slow");
													}
												});
											});
										});
										</script>
									</c:if>
								</c:forEach>
							</div>
							
							
							
							
							
							
							
							
							
							
							
							
							
						
						</div>
						
						<hr>
						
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
