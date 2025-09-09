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
							<i class="fa fa-fw fa-inbox"></i><small>Abertura
								de documento</small>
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

						<form class="form-horizontal" method="post" id="form-processo"
							action="sistema?page=processo"  onsubmit="DoSubmit();">
							<input type="hidden" name="action" value="salvarProtocolo">

							<p class="breadcrumb-ged">Dados do documento</p>
							<div class="form-group">
								<label class="col-sm-2 control-label">Serviços:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="assunto"
											id="assunto">
										<!-- <option value="533">CHAMADO TÉCNICO</option> -->
										<option value="">--</option>
										<c:forEach var="assunto" items="${assuntoList}">
											<option value="${assunto.idAssunto}" 
											data-fluxo="${fn:split(assunto.fluxo, ',')[0]}">${assunto.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							<div class="form-group">
								
								<c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
								<label class="col-sm-2 control-label">Protocolo:</label>       
								       <div class="col-sm-2">
									<input type="text" style='text-transform: uppercase'
										style='text-transform:uppercase' placeholder="Protocolo" name="numeroPro"
										class="form-control input-sm" id="processoCheckAjax">									 
									
								</div>
								       
								    </c:when>
								    
								    <c:otherwise>
								<label class="col-sm-2 control-label">Número:</label>        
								       <div class="col-sm-2">Geração Automática
									<%-- <input type="text" style='text-transform: uppercase'
										style='text-transform:uppercase' name="numeroProView"
										class="form-control input-sm" value="${protocolo}"
										id="processoCheckAjax" disabled>
									<input type="hidden" name="numeroPro" value="${protocolo}"> --%>
								</div>
								        
								    </c:otherwise>
								</c:choose>
								
								

								<div class="col-sm-4 checkProcess"
									style="display: none; padding-top: 7px;"></div>

							</div>
							
							
							
							
								<c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
									<div class="form-group">
										<label class="col-sm-2 control-label">Ordem de Compra:</label>	       
										       <div class="col-sm-2">
											<input type="text" style='text-transform: uppercase'
												style='text-transform:uppercase' placeholder="Ordem de Compra" name="ordemCompra"
												class="form-control input-sm">									 
											
											</div>
									</div>	       
								    </c:when>								    
								    
								</c:choose>							

							
							
							<%-- <c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
									 <div class="form-group">											
											<div class="col-sm-5">
												<input type="hidden" class="form-control input-sm"
													value="${usuarioSessao.descGrupo}" disabled>
											</div>
										</div>
								    </c:when>								    
								    
								    <c:otherwise>
											    <div class="form-group">
											<label class="col-sm-2 control-label">Orgão Destino:</label>
											<div class="col-sm-5">
												<input type="text" class="form-control input-sm"
													value="${usuarioSessao.descGrupo}" disabled>
											</div>
										</div>
								    
								    </c:otherwise>
								</c:choose>		 --%>				
							
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Local Destino:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="locDes" id="locDes">
									<!-- <option value="394">SUPORTE TÉCNICO</option> -->
										<c:forEach var="slList" items="${setorLocalList}">
											<c:if test="${slList.idSL == usuarioSessao.local}">
												<option value="${slList.idSL}">${slList.descricao}</option>
											</c:if>
										</c:forEach>
									</select>
								</div>
							</div>

							<div class="form-group">
							<c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
								     	<label class="col-sm-2 control-label">Data protocolo:</label>
								    </c:when>								    
								    <c:otherwise>
								        <label class="col-sm-2 control-label">Data abertura:</label>								        
								    </c:otherwise>
							</c:choose>
								
								<div class="col-sm-2">
									<input type="text" id="datepicker1"
										class="form-control input-sm" name="dataIni" value="${dataHoje}"
										placeholder="DD/MM/AAAA">
								</div>
								<c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
								     	<label class="col-sm-2 control-label">Data vencimento:</label>
								    </c:when>								    
								    <c:otherwise>
								       <label class="col-sm-2 control-label">Data conclusão:</label>								        
								    </c:otherwise>
							</c:choose>
								
								<div class="col-sm-2">
									<input type="text" id="datepicker2"
										class="form-control input-sm" name="dataFim"
										placeholder="DD/MM/AAAA">
								</div>
								<label class="col-sm-2 control-label">Prioridade:</label>
								<div class="col-sm-2">
									<select class="form-control input-sm" name="prioridade"
										id="prioridade">
										<option value="0">NÃO</option>
										<option value="1">SIM</option>
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">SLA:</label>
								<div class="col-sm-3">
									
									<select class="form-control input-sm" name="sla">
										<option value="0">--</option>
										<option value="1">CRÍTICA - 24H</option>
										<option value="2">ALTA - 72H</option>
										<option value="3">BAIXA - 120H</option>
										<option value="4">CUSTOMIZAÇÃO - A DEFINIR</option>
									</select>
								</div>
								<label class="col-sm-2 control-label">INPI:</label>
								<div class="col-sm-3">
									<input type="text" name="codProtocolo" class="form-control input-sm">
								</div>
							</div>


							<%-- <div class="form-group">
								<label class="col-sm-2 control-label">Unidade de Negócio:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="unidade" id="prioridade">
										<option value="">--</option>
										<c:forEach var="unidade" items="${unidadeModelList}">
											<option value="${unidade.id}">${unidade.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div> --%>
							
							<c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
								     	<p class="breadcrumb-ged">Dados do Fornecedor</p>

								    </c:when>								    
								    <c:otherwise>
								       <p class="breadcrumb-ged">Dados do Interessado / Envolvido /
								Cliente / Entidade</p>
								        
								    </c:otherwise>
							</c:choose>	
							
							<div class="form-group" style="display: none;">
								<label class="col-sm-2 control-label"></label>
								<div class="col-sm-4 inputFile">
									<div class="radio">
										
										<c:choose>
										    <c:when test="${usuarioSessao.orgaoEmpresa==54}">
										     	
										     	<label> <input type="radio"
											name="optionsRadios" id="radioOAB" value="oab" checked="checked">
											OAB
										</label>&nbsp; 
										<label> 
										 <input type="radio" name="optionsRadios"
											id="radioCpf" value="cpf"> CPF
										</label> &nbsp; 
										<label> <input type="radio"
											name="optionsRadios" id="radioCnpj" value="cnpj">
											CNPJ
										</label>
										     	
										     	  								       
										    </c:when>									    
										    <c:otherwise>
										    
										    	<label> <input type="radio"
											name="optionsRadios" id="radioOAB" value="oab">
											OAB
										</label>&nbsp; 
										<label> 
										 <input type="radio" name="optionsRadios"
											id="radioCpf" value="cpf" > CPF
										</label> &nbsp; 
										<label> <input type="radio"
											name="optionsRadios" id="radioCnpj" value="cnpj" checked="checked">
											CNPJ
										</label>
										    	
										    								        
										    </c:otherwise>
										</c:choose>
			
										
										
									</div>
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">CPF/CNPJ:</label>
								<div class="col-sm-3">
									<c:choose>
										    <c:when test="${usuarioSessao.orgaoEmpresa==54}">
										     	
														<input type="text" style='text-transform: uppercase'
												name="cpfCnpj" id="cpfCnpj"
												class="form-control input-sm"
												placeholder="Defina o tipo" readonly="readonly" required>    	
										
										     	
										     	  								       
										    </c:when>									    
										    <c:otherwise>									    
										    	
												    	<input type="text" style='text-transform: uppercase'
												name="cpfCnpj" id="cpfCnpj"
												class="form-control input-sm cpfMask"
												placeholder="Defina o tipo" readonly="readonly" required>
														    								        
										    </c:otherwise>
										</c:choose>										</div>
								<div class="col-sm-4">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#consultaRequerente"> <span
										class="glyphicon glyphicon-search"></span> Pesquisar
									</a> <a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#novoRequerente" id="clienteCadAjaxButton"> <span
										class="glyphicon glyphicon-inbox"></span> Novo
									</a>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nome/RazãoSocial:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="nomeRequerente" name="nomeRequerente" class="form-control input-sm"
										placeholder="Confirme CPF/CNPJ acima" readonly>
								</div>
							</div>
							
							 <div class="form-group">
								<label class="col-sm-2 control-label">Marca:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="campoMarca" name="campoMarca" class="form-control input-sm"
										placeholder="Marca">
									
								</div>
							</div>
							

							<br>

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
											<option value="${modelos.descricao}">${modelos.descricao}</option>
										</c:forEach>
									</select>
								</div> 
								
								<div class="col-sm-4">
									<a class="btn btn-default btn-sm" id="selectModeloPdf"> <span
										class="glyphicon glyphicon-copy"></span> Selecionar
									</a>
								</div>
							</div>
							<br>

							 <div id="loadModelo">
								<textarea name="texto" class="ckeditor-styled form-control" ></textarea>
<!-- 								<textarea name="texto"  id="texto"></textarea> -->
							</div>
							<br> 


							<p class="breadcrumb-ged">Unidade Origem</p>
							
							<c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
								    		    
													
							<div class="form-group">
								<label class="col-sm-2 control-label">Setor Origem:</label>
								<div class="col-sm-5">
									<label class="control-label">${usuarioSessao.descLocal}</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Remetente:</label>
								<div class="col-sm-5">
									<label class="control-label">${usuarioSessao.usuario}</label>
								</div>
							</div>
								    
								     	
								    </c:when>								    
								    <c:otherwise>
								    
										<%-- 	    <div class="form-group">
											<label class="col-sm-2 control-label">Órgão:</label>
											<div class="col-sm-5">
												<label class="control-label">${usuarioSessao.descGrupo}</label>
											</div>
										</div> --%>
										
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
								    
								        								        
								    </c:otherwise>
							</c:choose>
							
							
							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit">Cadastrar
										documento</button>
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
					<h4 class="modal-title">
						<i class="fa fa-search"></i> Consulta Cliente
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
						clientes</div>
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
						<span class="fa fa-inbox"></span> Novo Cliente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
			</div>
		</div>

	</div>

	<%@ include file="//includes/scriptText.jsp"%>

	<c:if test="${usuarioSessao.orgaoEmpresa==109 || usuarioSessao.orgaoEmpresa==49}">
		<script>
			$(document).ready(function() {
				$('#assunto').change(function() {
					$.ajax({
						url : 'ajax',
						data : {
							selectAssunto : $('#assunto').val()
						},
						success : function(dados) {
							$('#locDes').html(dados);
						}
					});
				});
			}); 
		</script>
	</c:if>
	
	 
	<script>
	function DoSubmit(){
		document.getElementById('locDes').disabled = false;
		return true;
		}
		</script>
	<script>
		$(document).on('click', '#selectModeloPdf', function() {
			// document.getElementById('texto').style.display = 'none';
			
			
		    var model = document.getElementById('modelos').value;
		    if (!model) { // Verifica se model é null ou vazio
		        // Remove todos os iframes
		        document.querySelectorAll('iframe').forEach(iframe => {
		            iframe.remove();
		        });
		    } else {
		        const div = document.getElementById('loadModelo'); // Corrigido o ID
		        const iframe = document.createElement('iframe'); // Corrigido createElement
// 		        iframe.src = 'modelopdf?path=' + model; // Removido ; extra
// 		        div.appendChild(iframe);

		        const listModeloJS = [
		            <c:forEach items="${listModelo}" var="modelo" varStatus="loop">
		                {
		                    documento: "${fn:escapeXml(modelo.documento)}",
		                    descricao: "${fn:escapeXml(modelo.descricao)}",
		                    modelo: `${fn:escapeXml(modelo.modelo)}`,
		                }${!loop.last ? ',' : ''}
		            </c:forEach>
		        ];
		        
		       
		        
		     // 1. Decodificar entidades HTML antes de inserir no CKEditor
		        function decodeHtmlEntities(html) {
		            const txt = document.createElement('textarea');
		            txt.innerHTML = html;
		            return txt.value;
		        }

		        // 2. Configurar o CKEditor para aceitar todo o HTML necessário
		        CKEDITOR.replace('texto', {
		            allowedContent: true,  // Permite todas as tags
		            extraAllowedContent: '*(*)[*]{*};table(*);td(*);tr(*);th(*)',  // Permite tabelas e atributos
		            entities: false,  // Não converter entidades
		            basicEntities: false
		        });

		        // 3. Ao carregar o modelo
		        listModeloJS.forEach(function(item) {
		            if (item.descricao === model) {
		                const decodedHtml = decodeHtmlEntities(item.modelo);
		                CKEDITOR.instances.texto.setData(decodedHtml);
		            }
		        });
		    }
		    
		    
		});
</script>
</body>

</html>
