	<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<div class="btn-group" style="float: right">
	
	<button type="button" class="btn btn-default btn-xs dropdown-toggle pull-right"
		data-toggle="dropdown">
		&nbsp<i class="fa fa-bars"></i> &nbsp Opções para esse atendimento &nbsp
	</button>
	<ul class="dropdown-menu">
		<li style="display: none;">
			<form action="#" method="post">
				<!-- FORMS FILHOS NÃO FUNCIONAM SE NAO TIVER ESSE FORM NULL -->
				<button type="submit">...</button>
			</form>
		</li>
		<li><form action="sistema?page=cliente" method="post">
										<input type="hidden" name="action" value="editar"> <input type="hidden"
											name="registro" value="${dadosProc.idCliente}">
										<input type="hidden" name="numPro" value="${numPro}">
										<input type="hidden" name="queryString" value="${queryString}">
										<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
								 			data-placement="top" data-hover="tooltip" >
										<i class="fa fa-pencil-square-o"></i> Editar Cliente
									  </button>
								     </form>
		</li>

		<c:if test="${usuario_proc == 0}">
			<li>
				<form action="sistema?page=workflow" method="post">
					<input type="hidden" name="action" value="vincularUsuario">
					<input type="hidden" name="numPro" value="${numPro}">
					<input type="hidden" name="processo" value="${processo}">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						type="submit" data-placement="top" data-hover="tooltip"
						title="Setar esse processo para um usuário em específico">
						<i class="fa fa-user"></i>&nbsp Setar usuário
					</button>
				</form>
			</li>
		</c:if>

		<c:if test="${usuario_proc > 0}">
			<li>
				<form action="sistema?page=workflow" method="post">
					<input type="hidden" name="action" value="salvarVincularUsuario">
					<input type="hidden" name="numPro" value="${numPro}">
					<input type="hidden" name="usuario" value="0">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						type="submit" data-placement="top" data-hover="tooltip"
						title="Processo na caixa de usuário deseja puxar para caixa de análise do setor">
						<i class="fa fa-user"></i>&nbsp Processo em análise por: <b>${dados.usuario_procDescricao}</b>,
						deseja retorná-lo à caixa de análise
					</button>
				</form>
			</li>
		</c:if>

		<c:if test="${not empty despacharProcesso && permissaoDataboxSetor eq 1}">
			<li><button onclick="window.location.href='#';" id="openDataboxForProccess"
				class="btn btn-default btn-sm btn-block btn-menu"
				data-placement="top" data-hover="tooltip"
				data-value="${dadosProc.numPro}" data-toggle="modal"
				data-target=".databox"> <i class="fa fa-inbox"
					aria-hidden="true"></i>&nbsp Databox Processo
			</button></li>
		</c:if>

		<c:if test="${fn:contains(permissoesPerfil, 53)}">
			<li><button onclick="window.open('sistema?page=generatorprocess&numpro=${dadosProc.numPro}&processo=${dadosProc.numero}', '_blank');"
				class="btn btn-default btn-sm btn-block btn-menu" target="_blank"
				data-placement="top" data-hover="tooltip" target="_blank"
				style="margin-right: 10px;"> <i class="fa fa-file-pdf-o"
					aria-hidden="true"></i>&nbsp Gerar Processo
			</button></li>
		</c:if>

		<c:if test="${fn:contains(permissoesPerfil, 76)}">
			<li><button onclick="window.location.href='sistema?page=auditoria&action=auditoriaPorProcesso&numPro=${dadosProc.numPro}&processo=${dadosProc.numero}';"
				class="btn btn-default btn-sm btn-block btn-menu"
				data-placement="top" data-hover="tooltip"
				style="margin-right: 10px;"> <i class="fa fa-list"
					aria-hidden="true"></i>&nbsp Auditoria
			</button></li>
		</c:if>
 
		<li><button onclick='javascript:window.open("sistema?page=processo&action=popup&proc=${dadosProc.numPro}", "_blank", "scrollbars=1,resizable=1,height=300,width=450");'
			style="margin-right: 10px;" href='#'
			class="btn btn-default btn-sm btn-block btn-menu"
			data-placement="top" data-hover="tooltip"
			title='Pop Up'> <span class="glyphicon glyphicon-barcode"
				aria-hidden="true"></span>&nbsp Gerar etiqueta de protocolo
		</button></li>

		<c:if test="${not empty despacharProcesso}">
			<li>
				<form action="sistema?page=workflow" method="post">
					<input type="hidden" name="action" value="despacharVariosSetores">
					<input type="hidden" name="numPro" value="${numPro}">
					<input type="hidden" name="processo" value="${processo}">
					<input type="hidden" name="assunto" value="${dadosProc.descAssunto}">
					<input type="hidden" name="Cliente" value="${dadosProc.nomeCli}">
					<input type="hidden" name="prioridade" value="${prioridade}">
					<input type="hidden" name="idTrami" value="${idTrami}">
					<input type="hidden" name="sequencial" value="${sequencial}">
					<input type="hidden" name="flag" value="1">

					<button class="btn btn-default btn-sm btn-block btn-menu"
						type="submit" data-placement="top" data-hover="tooltip"
						title="Despachar esse processo: ${processo}">
						<i class="fa fa-send"></i>&nbsp Despachar
					</button>
				</form>
			</li>
		</c:if>

		<c:if test="${fn:contains(permissoesPerfil, 48)}">
			<c:if test="${dadosProc.numPro != dadosCliente.documentoPrincipal}">
				<li>
					<form action="sistema?page=workflow" method="post">
						<input type="hidden" name="action" value="arquivar"> <input
							type="hidden" name="numPro" value="${numPro}"> <input
							type="hidden" name="processo" value="${processo}"> <input
							type="hidden" name="assunto" value="${dadosProc.descAssunto}"> <input
							type="hidden" name="idTrami" value="${idTrami}">
						<input type="hidden" name="flag" value="1">
						<input type="hidden" name="cliente" value="${dadosProc.nomeCli}">
						<input type="hidden" name="assuntoDesc"
							value="${dadosProc.descAssunto}">
						<button class="btn btn-default btn-sm btn-block btn-menu"
							type="submit" data-placement="top" data-hover="tooltip"
							title="Arquivar esse processo: ${processo}">
							<i class="fa fa-hdd-o"></i>&nbsp Arquivar
						</button>
					</form>
				</li>
			</c:if>
		</c:if>

		<c:if test="${fn:contains(permissoesPerfil, 49)}">
			<li>
				<form action="sistema?page=workflow" method="post">
					<input type="hidden" name="action" value="arquivarPermanente">
					<input type="hidden" name="numPro" value="${numPro}">
					<input type="hidden" name="processo" value="${processo}">
					<input type="hidden" name="assunto" value="${dadosProc.codAss}">
					<input type="hidden" name="idTrami" value="${idTrami}">
					<input type="hidden" name="flag" value="1">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						type="submit" data-placement="top" data-hover="tooltip"
						title="Arquivar permanente esse processo: ${processo}">
						<i class="fa fa-exclamation-circle"></i>&nbsp Enviar Arquivo
						Permanente
					</button>
				</form>
			</li>
		</c:if>

		<c:if test="${fn:contains(permissoesPerfil, 50)}">
			<li>
				<form action="sistema?page=fase" method="post">
					<input type="hidden" name="action" value="setarFase"> <input
						type="hidden" name="numPro" value="${numPro}"> <input
						type="hidden" name="processo" value="${processo}"> <input
						type="hidden" name="idTrami" value="${idTrami}">
					<input type="hidden" name="sequencial" value="${dados.sequencial}">
					<input type="hidden" name="flag" value="1">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						type="submit" data-placement="top" data-hover="tooltip"
						title="Despachar esse processo: ${processo}">
						<i class="fa fa-bullhorn"></i>&nbsp Prazo
					</button>
				</form>
			</li>
		</c:if>

		<c:if test="${fn:contains(permissoesPerfil, 52)}">
			<li>
				<form action="sistema?page=mesclagem" method="post">
					<input type="hidden" name="action" value="juntada"> <input
						type="hidden" name="numProOri" value="${numPro}"> <input
						type="hidden" name="processoOri" value="${processo}">
					<input type="hidden" name="prioridade" value="${prioridade}">
					<input type="hidden" name="idTrami" value="${idTrami}">
					<input type="hidden" name="sequencial" value="${dados.sequencial}">
					<input type="hidden" name="flag" value="1">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						type="submit" data-placement="top" data-hover="tooltip"
						title="Juntada de processo">
						<i class="fa fa-files-o"></i>&nbsp Juntada
					</button>
				</form>
			</li>
		</c:if>
		<c:if test="${fn:contains(permissoesPerfil, 80)}">
			<li>
				<form action="sistema?page=processo" method="post">
					<input type="hidden" name="action" value="editar"> <input
						type="hidden" name="registro" value="${numPro}">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						type="submit" data-placement="top" data-hover="tooltip"
						title="Editar informações do processo">
						<i class="fa fa-pencil-square-o"></i> Editar processo
					</button>
				</form>
			</li>
		</c:if>



		<li><script>
									$(document).ready(function() {
										$('#sendMailChamado-${numPro}').click(function() {	
											$('#returnSendMail').hide();
											$('#corpoEmail').show();
											$.ajax({
												url : 'email',
												data : {
													emailChamado : true,
													email : "${dados.emailCliente}",
													processo : "${processo}",
													numPro : "${numPro}"
												},
												success : function(dados) {
													$('#conteudoMail').html(dados);
												}
											});
										});
									});
									</script> <script type="text/javascript">
										if (${dados.slaHs>0} && ${dados.flagTrami != 0}){
											var today = Date.now();
											var inicio = new Date("${dados.dataRec}");
											document.getElementById("prazo-${numPro}").innerHTML = (${dados.slaHs}-(today-inicio)/36e5).toFixed(0) + "h";
										} else {
											document.getElementById("prazo-${numPro}").innerHTML = "";
										}
									</script> <a href="#" class="btn btn-default btn-sm btn-block btn-menu"
			style="padding: 5px 10px;" data-placement="top" data-hover="tooltip"
			title="Enviar e-mail" data-toggle="modal" data-target=".sendMail"
			data-value="${dados.emailCliente}" data-processo="${processo}"
			id="sendMailChamado-${numPro}"> <i class="fa fa-envelope-o"></i>
				Enviar e-mail
		</a></li>

	</ul>
</div>
<!-- <p style="display: inline; float: right; font-size:80%">Ação: &nbsp</p> -->