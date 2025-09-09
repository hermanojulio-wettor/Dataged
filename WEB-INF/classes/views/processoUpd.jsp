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

		<%@ include file="//includes/navbar.jsp"%>

		<div id="page-wrapper">

			<div class="container-fluid">

				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> Processo <small>Alteração
								do processo: <b>${dadosProc.numero}</b>
							</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">${mensagem}</p>
						</div>
					</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post" id="form-processo"
							action="sistema?page=processo">
							<input type="hidden" name="action" value="atualizar"> <input
								type="hidden" name="localOrigem" value="${dadosProc.localRes}">
							<input type="hidden" name="registro" value="${dadosProc.numPro}">
							<input type="hidden" name="status" value="${dadosProc.statusPro}">

							<p class="breadcrumb-ged">
								Dados do processo ID: <b>${dadosProc.numPro}</b>
							</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Acesso Cliente:</label>
								<div class="col-sm-10">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${dadosProc.processoOnline eq 1}">
												<input type="checkbox" name="processoOnline" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
											<c:when test="${dadosProc.processoOnline eq 0}">
												<input type="checkbox" name="processoOnline"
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
								<label class="col-sm-2 control-label">Assunto:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="assunto"
										id="prioridade">
										<option value="${dadosProc.codAss}">${dadosProc.descAssunto}</option>
										<option value="">--</option>
										<c:forEach var="assunto" items="${assuntoList}">
											<option value="${assunto.idAssunto}">${assunto.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							
							
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Nº Processo:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										style='text-transform:uppercase' name="numeroPro" readonly
										class="form-control input-sm" value="${dadosProc.numero}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">INPI:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										style='text-transform:uppercase' name="protocolo"
										class="form-control input-sm" value="${dadosProc.protocolo}">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Orgão Destino:</label>
								<div class="col-sm-5">
									<input type="text" class="form-control input-sm"
										value="${dadosProc.orgaoDestDesc}" disabled>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Local Destino:</label>
								<div class="col-sm-5">
									<input type="text" class="form-control input-sm"
										value="${dadosProc.localDestDesc}" disabled> <input
										type="hidden" name="locDes" value="${dadosProc.locDes}">
								</div>
							</div>

							<!-- 							<div class="form-group"> -->
							<!-- 								<label class="col-sm-2 control-label">Marca:</label> -->
							<!-- 								<div class="col-sm-5"> -->
							<!-- 									<input type="text" class="form-control input-sm" -->
							<%-- 										value="${dadosProc.campoMarca}"> <input --%>
							<%-- 										type="hidden" name="campoMarca" value="${dadosProc.campoMarca}"> --%>
							<!-- 								</div> -->
							<!-- 							</div> -->
							<div class="form-group">
								<label class="col-sm-2 control-label">Marca:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase' id="marca"
										name="marca" class="form-control input-sm" value="${dadosProc.campoMarca}">
								</div>
								</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Data abertura:</label>
										<div class="col-sm-2">
											<input type="text" id="datepicker1"
												class="form-control input-sm" name="dataIni"
												value="${dadosProc.dataTextIni}">
										</div>
										<label class="col-sm-2 control-label">Data conclusão:</label>
										<div class="col-sm-2">
											<input type="text" id="datepicker2"
												class="form-control input-sm" name="dataFim"
												value="${dadosProc.dataTextFim}">
										</div>
										<label class="col-sm-2 control-label">Prioridade:</label>
										<div class="col-sm-2">
											<select class="form-control input-sm" name="prioridade"
												id="prioridade">
												<c:choose>
													<c:when test="${dadosProc.prioridade eq 0}">
														<option value="0">NÃO</option>
													</c:when>
													<c:when test="${dadosProc.prioridade eq 1}">
														<option value="1">SIM</option>
													</c:when>
												</c:choose>

												<option value="0">--</option>
												<option value="0">NÃO</option>
												<option value="1">SIM</option>
											</select>
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">SLA:</label>
										<div class="col-sm-3">

											<select class="form-control input-sm" name="sla">
												<c:choose>
													<c:when test="${dadosProc.slaId == 4}">
														<option value="${dadosProc.slaId}">${dadosProc.slaDesc}
															- A definir</option>
													</c:when>
													<c:otherwise>
														<option value="${dadosProc.slaId}">${dadosProc.slaDesc}
															- ${dadosProc.slaHs}</option>
													</c:otherwise>
												</c:choose>
												<option value="0">--</option>
												<option value="1">CRÍTICA - 24H</option>
												<option value="2">ALTA - 72H</option>
												<option value="3">BAIXA - 120H</option>
												<option value="4">CUSTOMIZAÇÃO - A DEFINIR</option>
											</select>
										</div>
									</div>

									<%-- <div class="form-group">
								<label class="col-sm-2 control-label">Unidade de Negócio:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="unidade" id="unidade">
										<option value="${dadosProc.unidade}">${dadosProc.unidadeDesc}</option>
										<c:forEach var="unidade" items="${unidadeModelList}">
											<option value="${unidade.id}">${unidade.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div> --%>

									<p class="breadcrumb-ged">Dados do Interessado / Envolvido
										/ cliente</p>

									<div class="form-group">
										<label class="col-sm-2 control-label"></label>
										<div class="col-sm-4 inputFile">
											<div class="radio">
												<c:choose>
													<c:when test="${usuarioSessao.orgaoEmpresa==54}">

														<label> <input type="radio" name="optionsRadios"
															id="radioOAB" value="oab"> OAB
														</label>&nbsp; 
										<label> <input type="radio" name="optionsRadios"
															id="radioCpf" value="cpf"> CPF
														</label> &nbsp; 
										<label> <input type="radio" name="optionsRadios"
															id="radioCnpj" value="cnpj"> CNPJ
														</label>


													</c:when>
													<c:otherwise>

														<label> <input type="radio" name="optionsRadios"
															id="radioOAB" value="oab"> OAB
														</label>&nbsp; 
										<label> <input type="radio" name="optionsRadios"
															id="radioCpf" value="cpf"> CPF
														</label> &nbsp; 
										<label> <input type="radio" name="optionsRadios"
															id="radioCnpj" value="cnpj"> CNPJ
														</label>


													</c:otherwise>
												</c:choose>
											</div>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">CPF/CNPJ:</label>
										<div class="col-sm-3">

											<input type="text" style='text-transform: uppercase'
												name="cpfCnpj" id="cpfCnpj" class="form-control input-sm "
												value="${dadosProc.codReq}">
										</div>
										<div class="col-sm-4">
											<a class="btn btn-default btn-sm" data-toggle="modal"
												data-target="#consultaRequerente"> <span
												class="glyphicon glyphicon-search"></span> Pesquisar
											</a> <a class="btn btn-default btn-sm" data-toggle="modal"
												data-target="#novoRequerente" id="clienteCadAjaxButton">
												<span class="glyphicon glyphicon-inbox"></span> Novo
											</a>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Nome/RazãoSocial:</label>
										<div class="col-sm-5">
											<input type="text" style='text-transform: uppercase'
												id="nomeRequerente" name="nome"
												class="form-control input-sm" value="${dadosProc.nomeCli}"
												disabled> <input type="hidden"
												id="nomeRequerenteHidden" name="representante"
												value="${dadosProc.nomeCli}">
										</div>
									</div>

									<br>


									<p class="breadcrumb-ged">Envolvidos para acompanhar:</p>
									<div class="form-group">
										<label class="col-sm-2 control-label">CPF 1:</label>
										<div class="col-sm-4">
											<input type="text" name="emailCpf1" id="emailCpf1"
												class="form-control input-sm cpfMask"
												value="${dadosProc.emailCpf1}">
										</div>
										<label class="col-sm-2 control-label">Email 1:</label>
										<div class="col-sm-4">
											<input type="text" name="email1" id="email1"
												class="form-control input-sm" value="${dadosProc.email1}">
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">CPF 2:</label>
										<div class="col-sm-4">
											<input type="text" name="emailCpf2" id="emailCpf2"
												class="form-control input-sm cpfMask"
												value="${dadosProc.emailCpf2}">
										</div>
										<label class="col-sm-2 control-label">Email 2:</label>
										<div class="col-sm-4">
											<input type="text" name="email2" id="email2"
												class="form-control input-sm" value="${dadosProc.email2}">
										</div>
									</div>



									<div class="form-group">
										<label class="col-sm-2 control-label">Outros para
											acompanhar:</label>
										<div class="col-sm-10">
											<input type="text" name="emailCpfOutros" id="emailCpfOutros"
												class="form-control input-sm"
												value="${dadosProc.emailCpfOutros}">
											<p>
												<b>Acrescente primeiro o CPF(somente números) e depois o
													EMAIL, tudo separado por vírgula. EXP.: 12345678910,
													fulano@email.com, ...</b>
											</p>
										</div>
									</div>




									<!-- 							<br> -->

									<!-- 							<p class="breadcrumb-ged">Guarda de Espaços</p> -->
									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Galpão:</label> -->
									<!-- 								<div class="col-sm-5"> -->
									<!-- 									<select class="form-control input-sm" name="galpaoGuarda" -->
									<!-- 										id="prioridade"> -->
									<%-- 										<option value="${dadosProc.galpaoGuarda}">${dadosProc.descGalpao}</option> --%>
									<!-- 										<option value="">--</option> -->
									<%-- 										<c:forEach var="galpao" items="${galpaoList}"> --%>
									<%-- 											<option value="${galpao.codigo}">${galpao.descricao}</option> --%>
									<%-- 										</c:forEach> --%>
									<!-- 									</select> -->
									<!-- 								</div> -->
									<!-- 							</div> -->
									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Rua:</label> -->
									<!-- 								<div class="col-sm-5"> -->
									<!-- 									<select class="form-control input-sm" name="ruaGuarda" -->
									<!-- 										id="prioridade"> -->
									<%-- 										<option value="${dadosProc.ruaGuarda}">${dadosProc.descRua}</option> --%>
									<!-- 										<option value="">--</option> -->
									<%-- 										<c:forEach var="rua" items="${ruaList}"> --%>
									<%-- 											<option value="${rua.codigo}">${rua.descricao}</option> --%>
									<%-- 										</c:forEach> --%>
									<!-- 									</select> -->
									<!-- 								</div> -->
									<!-- 							</div> -->
									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Bloco:</label> -->
									<!-- 								<div class="col-sm-5"> -->
									<!-- 									<select class="form-control input-sm" name="blocoGuarda" -->
									<!-- 										id="prioridade"> -->
									<%-- 										<option value="${dadosProc.blocoGuarda}">${dadosProc.descBloco}</option> --%>
									<!-- 										<option value="">--</option> -->
									<%-- 										<c:forEach var="bloco" items="${blocoList}"> --%>
									<%-- 											<option value="${bloco.codigo}">${bloco.descricao}</option> --%>
									<%-- 										</c:forEach> --%>
									<!-- 									</select> -->
									<!-- 								</div> -->
									<!-- 							</div> -->

									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Andar:</label> -->
									<!-- 								<div class="col-sm-5"> -->
									<!-- 									<select class="form-control input-sm" name="andarGuarda" -->
									<!-- 										id="prioridade"> -->
									<%-- 										<option value="${dadosProc.andarGuarda}">${dadosProc.descAndar}</option> --%>
									<!-- 										<option value="">--</option> -->
									<%-- 										<c:forEach var="andar" items="${andarList}"> --%>
									<%-- 											<option value="${andar.codigo}">${andar.descricao}</option> --%>
									<%-- 										</c:forEach> --%>
									<!-- 									</select> -->
									<!-- 								</div> -->
									<!-- 							</div> -->

									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Pilha/Palete:</label> -->
									<!-- 								<div class="col-sm-5"> -->
									<!-- 									<select class="form-control input-sm" name="paleteGuarda" -->
									<!-- 										id="prioridade"> -->
									<%-- 										<option value="${dadosProc.paleteGuarda}">${dadosProc.descPalete}</option> --%>
									<!-- 										<option value="">--</option> -->
									<%-- 										<c:forEach var="palete" items="${paleteList}"> --%>
									<%-- 											<option value="${palete.codigo}">${palete.descricao}</option> --%>
									<%-- 										</c:forEach> --%>
									<!-- 									</select> -->
									<!-- 								</div> -->
									<!-- 							</div> -->

									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Caixa:</label> -->
									<!-- 								<div class="col-sm-5"> -->
									<!-- 									<select class="form-control input-sm" name="caixaGuarda" -->
									<!-- 										id="prioridade"> -->
									<%-- 										<option value="${dadosProc.caixaGuarda}">${dadosProc.descCaixa}</option> --%>
									<!-- 										<option value="">--</option> -->
									<%-- 										<c:forEach var="caixa" items="${caixaList}"> --%>
									<%-- 											<option value="${caixa.codigo}">${caixa.descricao}</option> --%>
									<%-- 										</c:forEach> --%>
									<!-- 									</select> -->
									<!-- 								</div> -->
									<!-- 							</div> -->

									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">RFID:</label> -->
									<!-- 								<div class="col-sm-3"> -->
									<!-- 									<input type="text" style='text-transform: uppercase' -->
									<%-- 										style='text-transform:uppercase' value="${dadosProc.rfid}" --%>
									<!-- 										name="rfid" class="form-control input-sm" placeholder="rfid"> -->
									<!-- 								</div> -->
									<!-- 							</div> -->

									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Caixa Física:</label> -->
									<!-- 								<div class="col-sm-3"> -->
									<!-- 									<input type="text" style='text-transform: uppercase' -->
									<!-- 										style='text-transform:uppercase' -->
									<%-- 										value="${dadosProc.caixaFisica}" name="caixaFisica" --%>
									<!-- 										class="form-control input-sm" placeholder="Caixa Física"> -->
									<!-- 								</div> -->
									<!-- 							</div> -->

									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Status Guarda:</label> -->
									<!-- 								<div class="col-sm-2"> -->
									<!-- 									<select class="form-control input-sm" name="statusGuarda" -->
									<!-- 										id="statusGuarda"> -->
									<%-- 										<c:choose> --%>
									<%-- 											<c:when test="${dadosProc.statusGuarda eq 0}"> --%>
									<!-- 												<option value="0">Armazenado</option> -->
									<%-- 											</c:when> --%>
									<%-- 											<c:when test="${dadosProc.statusGuarda eq 1}"> --%>
									<!-- 												<option value="1">Em cliente</option> -->
									<%-- 											</c:when> --%>
									<%-- 											<c:when test="${dadosProc.statusGuarda eq 2}"> --%>
									<!-- 												<option value="2">Digitalizado</option> -->
									<%-- 											</c:when> --%>
									<%-- 											<c:when test="${dadosProc.statusGuarda eq 9}"> --%>
									<!-- 												<option value="9">Descartado</option> -->
									<%-- 											</c:when> --%>
									<%-- 										</c:choose> --%>
									<!-- 										<option value="">--</option> -->
									<!-- 										<option value="0">Armazenado</option> -->
									<!-- 										<option value="1">Em cliente</option> -->
									<!-- 										<option value="2">Digitalizado</option> -->
									<!-- 										<option value="9">Descartado</option> -->
									<!-- 									</select> -->
									<!-- 								</div> -->
									<!-- 							</div> -->

									<!-- 							<div class="form-group"> -->
									<!-- 								<label class="col-sm-2 control-label">Organizador:</label> -->
									<!-- 								<div class="col-sm-5"> -->
									<!-- 									<select class="form-control input-sm" name="organizador"> -->
									<!-- 										<option value="0">--</option> -->
									<%-- 										<c:forEach var="list" items="${usuList}"> --%>

									<%-- 											<c:choose> --%>

									<%-- 												<c:when test="${list.idUsuario == dadosProc.organizador}"> --%>
									<%--             										<option selected="selected" value="${list.idUsuario}">${list.usuario}</option> --%>
									<%--          										</c:when>											 --%>

									<%-- 												<c:otherwise> --%>
									<%-- 										            <option value="${list.idUsuario}">${list.usuario}</option> --%>
									<%-- 										         </c:otherwise> --%>

									<%-- 											</c:choose> --%>



									<%-- 										</c:forEach> --%>
									<!-- 									</select> -->
									<!-- 								</div> -->
									<!-- 							</div> -->

									<!-- 							<br> -->

									<p class="breadcrumb-ged">Assunto / Observação / Editor de
										Texto</p>

									<br>
									<div class="form-group">
										<label class="col-sm-2 control-label">Modelos prontos:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm" name="modelos"
												id="modelos">
												<option value="">--</option>
												<c:forEach var="modelos" items="${listModelo}">
													<option value="${modelos.id}">${modelos.descricao}</option>
												</c:forEach>
											</select>
										</div>
										<div class="col-sm-4">
											<a class="btn btn-default btn-sm" id="selectModelo"> <span
												class="glyphicon glyphicon-copy"></span> Selecionar
											</a>
										</div>
									</div>
									<br>

									<div id="loadModelo">
										<textarea name="texto">${dadosProc.obs}</textarea>
									</div>
									<br>


									<p class="breadcrumb-ged">Responsável Origem</p>
									<div class="form-group">
										<label class="col-sm-2 control-label">Órgão:</label>
										<div class="col-sm-5">
											<label class="control-label">${usuarioSessao.descGrupo}</label>
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Setor:</label>
										<div class="col-sm-5">
											<label class="control-label">${usuarioSessao.descLocal}</label>
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Usuário:</label>
										<div class="col-sm-5">
											<label class="control-label">${usuarioSessao.usuario}</label>
										</div>
									</div>

									<hr>
									<div class="form-group">
										<div class="col-sm-6 col-xs-9">
											<button class="btn btn-primary" type="submit">Atualizar
												processo</button>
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




	<!-- Modal -->
	<div class="modal fade" id="consultaRequerente" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<i class="fa fa-search"></i> Consulta requerente
					</h4>
				</div>
				<div class="modal-body form-horizontal">

					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								id="nomeRequerenteConsult" name="requerenteModal"
								class="form-control input-sm"
								placeholder="Digite o Nome ou Razão Social">
						</div>
					</div>
					<p class="breadcrumb-ged">Resultado</p>
					<div id="conteudoAjaxModal">Digite para carregar os
						requerentes</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default btn-sm"
						data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="novoRequerente" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<span class="fa fa-inbox"></span> Novo Requerente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
			</div>
		</div>

	</div>

	<%@ include file="//includes/scriptText.jsp"%>

<script>
//Função que será chamada quando o select de assunto for alterado
function carregarSubassuntos() {
    const selectAssunto = document.getElementById('prioridade');
    const assuntoId = selectAssunto.value;
    const containerSubassunto = document.createElement('div');
    containerSubassunto.className = 'col-sm-5 col-sm-offset-2'; // Ajuste conforme seu layout
    
    // Remove o select de subassunto anterior se existir
    const subassuntoExistente = document.getElementById('subassunto-container');
    if (subassuntoExistente) {
        subassuntoExistente.remove();
    }

    // Verifica se um assunto válido foi selecionado (não é vazio)
    if (assuntoId && assuntoId !== "") {
        // Faz a chamada REST GET
        fetch('/dataged/subassunto?action=listar&assunto='+assuntoId) // Substitua pela sua URL real
            .then(response => {
                if (!response.ok) {
                    throw new Error('Erro na requisição');
                }
                return response.json();
            })
            .then(subassuntos => {
                // Cria o novo select de subassuntos
                const selectSubassunto = document.createElement('select');
                selectSubassunto.className = 'form-control input-sm';
                selectSubassunto.name = 'subassunto';
                selectSubassunto.id = 'subassunto';
                
                // Adiciona a opção padrão
                const optionPadrao = document.createElement('option');
                optionPadrao.value = "";
                optionPadrao.textContent = "-- Selecione um subassunto --";
                selectSubassunto.appendChild(optionPadrao);
                
                // Adiciona as opções de subassuntos
                subassuntos.forEach(subassunto => {
                    const option = document.createElement('option');
                    option.value = subassunto.id;
                    option.textContent = subassunto.descricao;
                    selectSubassunto.appendChild(option);
                });
                
                // Cria o container e adiciona o select
                containerSubassunto.id = 'subassunto-container';
                containerSubassunto.appendChild(selectSubassunto);
                
                // Insere após o select de assunto
                selectAssunto.closest('.col-sm-5').after(containerSubassunto);
            })
            .catch(error => {
                console.error('Erro ao carregar subassuntos:', error);
                alert('Não foi possível carregar os subassuntos');
            });
    }
}

// Adiciona o event listener ao select de assunto
document.getElementById('prioridade').addEventListener('change', carregarSubassuntos);

</script>

</body>

</html>
