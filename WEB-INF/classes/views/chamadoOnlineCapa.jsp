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

		<nav class="navbar navbar-static-top"> <img
			src="web-files-new/img/login-default.png" width="200"
			style="margin: 20px 30px 0;" /> </nav>


		<div id="page-wrapper2">

			<div class="container-fluid">


				<!-- Page Heading -->
				<div class="row">
					<div class="col-sm-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> <small>Número:</small>
							${dadosProc.numero} <a href='#'
								class="btn btn-default btn-sm pull-right"
								onClick="javascript:history.go(-1)">Voltar
								para lista de chamados</a>
						</h3>
						<h4>
							<small>Assunto:</small> <b>${dadosProc.descAssunto}</b>

							<c:choose>
								<c:when test="${dadosProc.statusPro == 0}">
									<span class="col-xs-1 label label-success pull-right">Aberto</span>
								</c:when>
								<c:when test="${dadosProc.statusPro == 1}">
									<span class="col-xs-1 label label-success pull-right">Andamento</span>
								</c:when>
								<c:when test="${dadosProc.statusPro == 2}">
									<span class="col-xs-1 label label-default pull-right">Arquivado</span>
								</c:when>
								<c:when test="${dadosProc.statusPro == 9}">
									<span class="col-xs-1 label label-danger pull-right">Arquivo
										Permanente</span>
								</c:when>
							</c:choose>

							<c:if test="${dadosProc.prioridade == 1}">
								<span class="col-xs-1 label label-danger pull-right"
									style="margin-right: 10px;">Prioridade</span>
							</c:if>

						</h4>
						<hr>
					</div>
					<div class="col-sm-12"></div>
				</div>


				<div class="row">

					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
								${mensagem}
							</p>
						</div>
					</c:if>

					<c:if test="${not empty erro}">
						<div class="col-lg-12">
							<div class="alert alert-danger alert-dismissable" id="newCall">
								<button type="button" class="close" data-dismiss="alert"
									aria-hidden="true">×</button>
								<i class="fa fa-times"></i> ${erro}
							</div>
						</div>
					</c:if>

					<div class="col-sm-12">

						<br>
						<p class="breadcrumb-ged">Informações gerais do chamado
							técnico</p>

						<div class="container-fluid">

							<label class="col-xs-2 text-right">ID:</label>
							<p class="col-xs-1">${dadosProc.numPro}${dadosProc.anoPro}&nbsp</p>

							<p class="col-xs-9 text-right">
								<b>Data de Cadastro:</b>
								<fmt:formatDate value="${dadosProc.dataCadastro}" type="date"
									pattern="dd/MM/yyyy HH:mm" />
							</p>

							<label class="col-xs-2 text-right">Número:</label>
							<p class="col-xs-4">${dadosProc.numero}&nbsp;</p>

							<p class="col-xs-3 text-right">&nbsp;</p>

							<p class="col-xs-3 text-right">&nbsp;</p>

							<label class="col-xs-2 text-right">Assunto:</label>
							<p class="col-xs-10">${dadosProc.descAssunto}&nbsp</p>
							<label class="col-xs-2 text-right">Orgão destino:</label>
							<p class="col-xs-10">${dadosProc.orgaoDestDesc}&nbsp;</p>
							<label class="col-xs-2 text-right">Local destino:</label>
							<p class="col-xs-10">${dadosProc.localDestDesc}&nbsp;</p>

							<label class="col-xs-2 text-right">Responsável:</label>
							<p class="col-xs-10">${dadosProc.emailRes}&nbsp;</p>

							<label class="col-xs-2 text-right">Orgão Origem:</label>
							<p class="col-xs-10">${dadosProc.orgaoRespDesc}&nbsp;</p>
							<label class="col-xs-2 text-right">Local Origem:</label>
							<p class="col-xs-10">${dadosProc.localRespDesc}&nbsp;</p>

							<label class="col-xs-2 text-right">Data Início:</label> <label
								class="col-xs-1 text-left">${dadosProc.dataTextIni}&nbsp;</label>
							<label class="col-xs-2 text-right">Data Fim:</label> <label
								class="col-xs-1 text-left">${dadosProc.dataTextFim}&nbsp;</label>
							<label class="col-xs-6">&nbsp;</label>

						</div>

						<br>
						<c:if test="${not empty juntadaList}">
							<p class="breadcrumb-ged" id="cabecalhoListJuntada">
								Juntada
								<button class="btn btn-default btn-xs" id="juntadaList"
									data-value="${dadosProc.numPro}">
									<i class="fa fa-refresh "></i> Atualizar
								</button>
								<%-- <span class="pull-right">Total de registros: ${contador}</span> --%>
							</p>
							<div id="listaJuntada">
								<%@ include file="processoListAjaxJuntada.jsp"%>
							</div>
							<br />
						</c:if>

						<div class="breadcrumb-ged clearfix">Dados do Cliente</div>
						<div class="container-fluid">
							<label class="col-sm-2 text-right">CPF/OAB:</label>
							<p class="col-sm-10">${dadosProc.codReq}&nbsp</p>
							<label class="col-sm-2 text-right">Nome:</label>
							<p class="col-sm-10">${dadosProc.nomeCli}&nbsp</p>
							<%-- <label class="col-sm-2 text-right">Razão Social:</label>
									<p class="col-sm-10">${dadosProc.razaoSocial}&nbsp</p> --%>
						</div>

						<div class="breadcrumb-ged clearfix">Observação</div>
						<div class="container-fluid">
							<div class="col-sm-2">&nbsp;</div>
							<div class="col-sm-8">
								<div
									style="border: dashed 1px #ccc; padding: 15px 15px; display: flow-root; margin-bottom: 15px;">
									<div class="col-sm-12">
										<hr>
									</div>
									<div class="col-sm-12">${dadosProc.obs}</div>
									<div class="col-sm-12" style="display: flow-root;">
										<hr>
									</div>
								</div>
							</div>
							<div class="col-sm-2">&nbsp;</div>
						</div>


						<br>
						<div class="breadcrumb-ged clearfix">Listagem das
							Tramitações</div>


						<c:choose>
							<c:when test="${empty tramiList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhuma movimentação encontrado para esse processo!
								</div>
							</c:when>
							<c:otherwise>
								<table class="table table-striped" style="font-size: 12px;">
									<thead>
										<tr>
											<th class="text-center">Local Trami</th>
											<th class="text-center">Data/Hora Trami</th>
											<th class="text-center">Usuário Trami</th>

											<th class="text-center">Local Rec</th>
											<th class="text-center">Data/Hora Rec</th>
											<th class="text-center">Usuário Rec</th>

											<th class="text-center">Status</th>
											<th class="text-center">Ações</th>
										</tr>
									</thead>
									<tbody>

										<c:forEach var="dados" items="${tramiList}">

											<tr>
												<td class="text-center">${dados.locTramiDesc}&nbsp</td>
												<td class="text-center"><fmt:formatDate
														value="${dados.dataTrami}" type="date"
														pattern="dd/MM/yyyy HH:mm" /></td>
												<td class="text-center">${dados.usuTrami}&nbsp</td>

												<td class="text-center">${dados.locRecDesc}&nbsp</td>
												<td class="text-center"><fmt:formatDate
														value="${dados.dataRec}" type="date"
														pattern="dd/MM/yyyy HH:mm" /></td>
												<td class="text-center">${dados.usuRec}&nbsp</td>


												<td class="text-center"><c:choose>
														<c:when test="${dados.flagTrami == 0}">
															<span class="label label-default">Aguardando
																receber</span>
														</c:when>
														<c:when test="${dados.flagTrami == 1}">
															<span class="label label-default">Em análise</span>
														</c:when>
														<c:when test="${dados.flagTrami == 2}">
															<span class="label label-default">Enviado/Ñ
																recebido</span>
														</c:when>
														<c:when test="${dados.flagTrami == 8}">
															<span class="label label-danger">Desativado</span>
														</c:when>
														<c:when test="${dados.flagTrami == 9}">
															<span class="label label-success">Concluido</span>
														</c:when>
													</c:choose></td>
												<td class="text-center">
													<div class="btn-group">
														<button type="button"
															class="btn btn-default btn-xs dropdown-toggle"
															data-toggle="dropdown">
															&nbsp<i class="fa fa-bars"></i>&nbsp
														</button>
														<ul class="dropdown-menu">
															<li>
																<button
																	class="btn btn-default btn-sm btn-block btn-menu"
																	type="submit" data-placement="top"
																	data-numpro="${dadosProc.numPro}"
																	data-value="${dados.idGedTramita}"
																	data-orgao="${orgao}" data-hover="tooltip"
																	title="Visualizar" data-toggle="modal"
																	data-target=".tempPdf" id="tempPdfChamado">
																	<i class="fa fa-file-o"></i> Visualizar OBS
																</button>
															</li>
														</ul>
													</div>
												</td>

											</tr>


										</c:forEach>

									</tbody>
								</table>
							</c:otherwise>
						</c:choose>



						<br>
						<div class="breadcrumb-ged clearfix">Listagem das
							Movimentações</div>

						<div id="listaMovimentacao">


							<c:choose>
								<c:when test="${empty moviList}">
									<div class="text-center">
										<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
										Nenhuma movimentação encontrado para esse processo!
									</div>
								</c:when>
								<c:otherwise>
									<table class="table table-striped" style="font-size: 12px;">
										<thead>
											<tr>
												<th>Local</th>
												<th>Usuário</th>
												<th>Data/Hora</th>
												<th class="text-center col-sm-1">Ações</th>
											</tr>
										</thead>
										<tbody>

											<c:forEach var="dados" items="${moviList}">

												<tr>
													<td>${dados.locTramiDesc}&nbsp</td>
													<td>${dados.usuTrami}&nbsp</td>
													<td><fmt:formatDate value="${dados.dataRec}"
															type="date" pattern="dd/MM/yyyy HH:mm" /></td>
													<td class="text-center">
														<div class="btn-group">
															<button type="button"
																class="btn btn-default btn-xs dropdown-toggle"
																data-toggle="dropdown">
																&nbsp<i class="fa fa-bars"></i>&nbsp
															</button>
															<ul class="dropdown-menu">
																<li>
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-numpro="${dadosProc.numPro}"
																		data-value="${dados.idGedTramita}"
																		data-orgao="${orgao}" data-hover="tooltip"
																		title="Visualizar" data-toggle="modal"
																		data-target=".tempPdf" id="tempPdfChamado">
																		<i class="fa fa-file-o"></i> Visualizar OBS
																	</button>
																</li>
															</ul>
														</div>
													</td>

												</tr>


											</c:forEach>

										</tbody>
									</table>
								</c:otherwise>
							</c:choose>



						</div>



						<div id="visualizarDoc" style="display: none;">
							<br> Arquivo: <b class="nomeArquivo"></b>
							<button class="btn btn-default btn-xs pull-right"
								id="voltarListaArq">
								<i class="fa fa-angle-double-left "></i> Voltar para lista
							</button>
							<hr>
							<div id="viewArq" class="text-center"></div>
						</div>

						<br>
						<p class="breadcrumb-ged" id="cabecalhoList">
							Listagem de documentos enviados &nbsp;|&nbsp;
							
							<c:if test="${dadosProc.statusPro != 2 && localTrami == 390}">
								<a href="peticionamentodataged?action=enviarNovoArquivo
										&protocolo=${dadosProc.numPro}
										&cnpj=${dadosProc.codReq}
										&email=${email}
										&numPro=${dadosProc.numPro}
										&idProcesso=${dadosProc.numPro}
										&processo=${dadosProc.numero}
										" 
									class="btn btn-default btn-xs">Upload GED</a>
							</c:if>

						</p>
						<div id="listaDeDocs">
							<c:choose>
								<c:when test="${empty arquivoList}">
									<div class="text-center">
										<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
										Nenhum arquivo encontrado para esse processo!
									</div>
								</c:when>
								<c:otherwise>
									<table class="table table-striped table-hover table-dois">
										<thead>
											<tr>
												<th>Arquivo</th>
												<th class="text-center">Versão</th>
												<th class="text-center">Tamanho</th>
												<th class="text-center">Páginas</th>
												<th>Setor/Usuário</th>
												<th>Tipo/Subtipo</th>
												<th class="text-center">Data</th>
												<th class="text-center">Ação</th>
											</tr>
										</thead>
										<tbody>

											<c:forEach var="dados" items="${arquivoList}">

												<tr>
													<td>${dados.fileName}</td>
													<td class="text-center">${dados.versao}</td>
													<td class="text-center">${dados.fileSizeMb}</td>
													<td class="text-center"><c:choose>
															<c:when test="${dados.paginas == 0}">
																	--
																</c:when>
															<c:otherwise>
																	${dados.paginas}
																</c:otherwise>
														</c:choose></td>
													<td>${dados.setor}/${dados.email}</td>
													<td>${dados.codTipoDesc}/${dados.codSubTipoDesc}</td>
													<td class="text-center">${dados.dataText}</td>
													<td class="text-center">
														<div class="btn-group">
															<button type="button"
																class="btn btn-default btn-xs dropdown-toggle"
																data-toggle="dropdown">
																&nbsp<i class="fa fa-bars"></i>&nbsp
															</button>
															<ul class="dropdown-menu">
																<li>
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		data-placement="top" data-hover="tooltip"
																		title="Visualizar Documento ${dados.fileName}"
																		data-toggle="modal" data-target=".tempPdf"
																		data-value="${dados.idArqDoc}"
																		data-file="${dados.hash}"
																		data-name="${dados.fileName}" id="arqProChamado">
																		<i class="fa fa-file-o"></i> Visualizar Documento
																	</button>
																</li>
																<li>
																	<a href="DATAGED-PET?path=${dados.hash}&load='true'" download="${dados.hash}"
																	style="display: none" id="filelink${dados.hash}"></a>
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		data-placement="top" data-hover="tooltip"
																		title="Baixar arquivo ${dados.fileName}"
																		onclick="myFunction('${dados.hash}')">
																		<i class="fa fa-download"></i>Baixar arquivo
																	</button>
																</li>
															</ul>
														</div>
													</td>
												</tr>
											</c:forEach>

										</tbody>
									</table>

								</c:otherwise>
							</c:choose>
						</div>


					</div>



				</div>

				<br> <br> <br> <br>

			</div>


		</div>
		<!-- /.container-fluid -->

	</div>
	<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<!-- Modal -->
	<div class="modal fade tempPdf" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Visualizar</h4>
				</div>
				<div class="modal-body">
					<div class="col-sm-12">
						<div
							style="border: dashed 1px #ccc; padding: 15px 15px; display: flow-root; margin-bottom: 15px;">
							<img src="web-files-new/img/login-default.png" width="100"
								class="pull-left home-logo" style="margin-top: 8px;" /> <br>
							<div class="col-sm-12">
								<hr>
							</div>
							<div id="conteudoPdfChamado" class="col-sm-12"></div>
							<div class="col-sm-12" style="display: flow-root;">
								<hr>
							</div>
						</div>
					</div>
				</div>
				<div class="modal-footer" style="display: flow-root;">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>


<%-- 
	<div class="modal fade upload-ged" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Visualizar</h4>
				</div>
				<div class="modal-body">



						<div id="uploadGed">

							<br>


							<form class="form-horizontal" id="fazerUpload" method="post"
								action="peticionamentodataged&action=salvarArquivo&proc=${dadosProc.numPro}"
								enctype="multipart/form-data">


								<p class="breadcrumb-ged">Arquivo para upload</p>

								

								<div class="form-group">
									<label class="col-sm-3 control-label">Tipo documento:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="tipoDoc"
											id="selectSubtipo" required>
											<option value="">--</option>
											<c:forEach var="tipo" items="${listTipo}">
												<option value="${tipo.idTipo}">${tipo.descricaoTipo}</option>
											</c:forEach>
										</select>
									</div>
								</div>

								<div class="form-group">
									<label class="col-sm-3 control-label">Subtipo
										documento:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="subTipoDoc"
											id="subtipos">
											<option>--</option>
										</select>
									</div>
								</div>

								<div class="form-group">
									<label class="col-sm-3 control-label"> <span
										class="glyphicon glyphicon-paperclip"></span> Anexar:
									</label>
									<div class="col-sm-6 inputFile">
										<input type="file" name="arquivo" multiple required>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-3 control-label"></label>
									<div class="col-sm-6 col-xs-9">
										<button class="btn btn-success btn-sm" id="fazerUploadButton">Fazer
											upload</button>
									</div>
								</div>
							</form>
						</div>

						<div id="mensagemUpload" style="display: none;"
							class="text-center">
							<div id="viewReturn"></div>
							<br>
							<button class="btn btn-default btn-xs" id="voltarUpload">
								<i class="fa fa-angle-double-left "></i> Voltar para UploadGED
							</button>
							<br> <br>
						</div>








				</div>
				<div class="modal-footer" style="display: flow-root;">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>
 --%>

	<script>
		$(document).ready(function() {
			$(document).on('click', '#tempPdfChamado', function() {
				$varNumpro = $(this).data('numpro');
				$varValue = $(this).data('value');
				$varOrgao = $(this).data('orgao');
				$.ajax({
					url : 'ajax',
					data : {
						openTempPdfTramiChamado : $varValue,
						numpro : $varNumpro,
						orgao : $varOrgao,
					},
					success : function(dados) {
						$('#conteudoPdfChamado').html(dados);
					}
				});

			});
		});

		$(document).on('click', '#arqProChamado', function() {
			$varName = $(this).data('name');
			$varValue = $(this).data('value');
			$varFile = $(this).data('file');

			$.ajax({
				url : 'ajax',
				data : {
					arqProChamado : $varValue,
					nomeArq : $varFile,
					dirArq : "${orgao}"
				},
				success : function(dados) {
					$("#conteudoPdfChamado").html(dados);
				}
			});
		});
		
		function myFunction(link) {
			var file = 'filelink' + link;
			document.getElementById(file).click();
			}
	</script>


	<script src="web-files-new/js/scriptsProcesso.js"></script>

	<%@ include file="//includes/scriptText.jsp"%>


</body>

</html>

