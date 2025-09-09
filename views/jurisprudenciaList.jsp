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
							<i class="fa fa-gavel fa-fw"></i> Jurisprudência <small>Listagem
								de documentos encontrados</small> 
								
								
								<!-- <a href="sistema?page=consulta&actionconsultarProcesso&imprimirExportar=true" class="btn btn-default btn-xs pull-right" style="margin-left: 10px;">Imprimir/Exportar</a>
								 -->
								<!-- <a
								href="sistema?page=processo&action=listar"
								class="btn btn-default btn-xs pull-right"
								style="margin-left: 10px;">Atualizar </a> <a href="#"
								class="btn btn-default btn-xs pull-right" id="btnExport"
								style="margin-left: 10px;">Exportar pra XLS</a> <a href="#"
								class="btn btn-default btn-xs pull-right"
								onclick="printDiv('content')"> Imprimir </a> -->
						</h3>
					</div>
				</div>
				<!-- /.row -->
				
				
                <div role="tabpanel" class="tab-pane fade in" id="documentos">
                    <div id="visualizarDoc" style="display: none;">
                        <br> Arquivo: <b class="nomeArquivo"></b>
                        <button class="btn btn-default btn-xs pull-right"
                                id="voltarListaArq">
                            <i class="fa fa-angle-double-left "></i> Voltar para lista
                        </button>
                        <hr>
                        <div id="viewArq" class="text-center"></div>
                    </div>
                    
<!--                     <div id="listaDeDocs"> -->
<%--                         <%@ include file="jurisprudenciaList.jsp" %> --%>
<!--                     </div> -->
                </div>
                        
				<div class="row" id="listaDeDocs">
					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
								${mensagem}
							</p>
						</div>
					</c:if>
					<div class="col-sm-12" id="content">
						<p class="breadcrumb-ged">
							Listagem de <b>${ arquivoList.size()}</b> documentos encontrados
						</p>
						
						<c:choose>
							<c:when test="${empty arquivoList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhum resultado encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>
								<table class="table table-striped table-hover table-dois table-responsive">
            <thead>
            <tr>
                <th>Arquivo</th>
                <th class="text-center">Versão</th>
                <th class="text-center">Tamanho</th>
                <th class="text-center">Páginas</th>
                <th>Requerente</th>
                <th>Marca</th>
                <th>Tipo Empresa</th>
                <th>Tipo/Subtipo</th>
<!--                 <th>OCR</th> -->
<!--                 <th>Observação</th>                 -->
                <th class="text-center">Data</th>
<!--                 <th class="text-center">Data Criação</th> -->
<!--                 <th class="text-center">Ass Digital</th> -->
                <th class="text-center">Ação</th>
            </tr>
            </thead>
            <tbody class='borderless'>
            <c:forEach var="dados" items="${arquivoList}" varStatus="theCount">
            
            <c:choose>
				<c:when test="${i.count % 2 == 0}">
						<c:set var='cor' value='#fffafa' />
<%-- 					<c:set var='cor' value='#EEEEEE' /> --%>
				</c:when>
				<c:otherwise>
					<c:set var='cor' value='#FFFFFF' />
				</c:otherwise>
			</c:choose>
                <tr>
<%--                         <c:if test="${not empty dados.semEfeitoJustificativa}"> --%>
<!--                             style="background-color: #EEEEEE;" -->
<%--                         </c:if> --%>
<!--                 > -->
<%--                     <td><c:out value="${theCount.count}"/></td> --%>
                    <td>
                        <c:choose>
                            <c:when test="${fn:length(dados.fileName) > 50}">
                                ${fn:substring(dados.fileName, 0, 50).concat('...')}
                            </c:when>
                            <c:otherwise>
                                ${dados.fileName}
                            </c:otherwise>
                        </c:choose>
                        
                    </td>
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
							
					
                    <td>${dados.nomeRequerente}</td>
                    
						
						    
					    
                    <td class="text-break" style="max-width: 200px;">${dados.marca}</td>
                    <td><c:choose>
					    <c:when test="${dados.tipoEmpresa=='1'}">
					        Prospect. 
					    </c:when>    
					    <c:when test="${dados.tipoEmpresa=='2'}">
					        Terceiro. 
					    </c:when> 
					    <c:otherwise>
					    </c:otherwise>
					</c:choose>
					</td>	
<%--                     <td class="text-break" style="max-width: 200px;">${dados.tipoEmpresa}</td>           --%>
                    <td>${dados.codTipoDesc}/${dados.codSubTipoDesc}</td>
<!-- 					<td>OCR</td> -->
<%-- 					<td class="text-break" style="max-width: 300px;">${dados.observacao}</td> --%>
					
                    <td class="text-center">
                        <fmt:formatDate pattern="dd/MM/yyyy HH:mm" value="${dados.dataCadastro}"/>
                    </td>
<!-- 					<td class="text-center"> -->
<%--                         ${dados.dataTextCriacaoDoc} --%>
<!--                     </td> -->
<%--                     <td class="text-center"><c:choose> --%>
<%--                         <c:when test="${dados.assinatura != null }"> --%>
<%--                             <c:if test="${dados.countSelos > 0}"> --%>
<%--                                 ${dados.countSelos} --%>
<%--                             </c:if> --%>
<!--                             <i style="color: green" class="fa fa-check fa-1x" data-hover="tooltip" title="Assinado"></i> -->
<%--                         </c:when> --%>
<%--                         <c:otherwise> --%>
<!--                             --<i style="color: red" class="fa fa-exclamation-circle fa-1x" data-hover="tooltip" title="Pendente"></i> -->
<%--                         </c:otherwise> --%>
<%--                     </c:choose> --%>
<!--                     </td> -->
							<td class="text-center">
	                        <div class="btn-group">
	                            <button type="button" class="btn btn-default btn-xs dropdown-toggle" data-toggle="dropdown">
	                                &nbsp<i class="fa fa-bars"></i>&nbsp
	                            </button>
	                            <ul class="dropdown-menu">
	                                <c:if test="${fn:contains(permissoesPerfil, 60)}">
	                                    <li>
	                                        <button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
	                                                data-hover="tooltip" title="Visualizar Documento ${dados.fileName}"
	                                                data-value="${dados.idArqDoc}" data-file="${dados.hash}"
	                                                data-name="${dados.fileName}"
	                                                id="arqPro">
	                                            <i class="fa fa-file-o"></i> Visualizar Documento
	                                        </button>
	                                    </li>
	                                </c:if>
	                                
	                                <c:if test="${fn:contains(permissoesPerfil, 60)}">
	                                    <li>
	                                        <form action="sistema?page=DATAGED" method="post">
	                                            <input type="hidden" name="path" value="${dados.hash}">
	                                            <input type="hidden" name="load" value="true">
	                                            <button class="btn btn-default btn-sm btn-block btn-menu"
	                                                    data-placement="top"
	                                                    data-hover="tooltip" title="Download do Anexo ${dados.fileName}"
	                                                    data-value="${dados.idArqDoc}" data-file="${dados.hash}"
	                                                    data-name="${dados.fileName}"
	                                                    id="downloadAnexo">
	                                                <i class="fa fa-download"></i> Download do Anexo
	                                            </button>
	                                        </form>
	                                    </li>
	                                </c:if>
	                              </ul>
	                         </div>
	                        </td>        
	                                
					                </tr>
					                <tr style="background: ${cor}; font-weight: normal;">
					                <td colspan="2" class="col-sm-1 text-center">
													<button id="showObs-${dados.idArqDoc}" class="btn btn-xs btn-default pull-right" style="margin-left: 10px; display: block;">Mostrar observação</button>
													<button id="hideObs-${dados.idArqDoc}" class="btn btn-xs btn-default pull-right" style="margin-left: 10px; display: none;">Esconder observação</button>
												</td>
									<tr>
					                <script>
											$(document).ready(function() {
												$('#showObs-${dados.idArqDoc}').click(function() {
													$("#viewObs-${dados.idArqDoc}").fadeIn();
													$("#hideObs-${dados.idArqDoc}").fadeIn();
													$("#showObs-${dados.idArqDoc}").hide();
												});
												$('#hideObs-${dados.idArqDoc}').click(function() {
													$("#viewObs-${dados.idArqDoc}").hide();
													$("#hideObs-${dados.idArqDoc}").hide();
													$("#showObs-${dados.idArqDoc}").fadeIn();
												});
											});
									</script>
									<tr style="background: ${cor}; font-weight: ${negrito}; display: none;" id="viewObs-${dados.idArqDoc}">
												<td colspan="7">
												<div class="col-sm-12" style="border: 1px #ccc dashed; padding: 15px 15px; background: #fff;">
													${dados.observacao}
												</div>
												</td>
											</tr>
					            </c:forEach>
					
					            </tbody>
					        </table>
							</c:otherwise>
						</c:choose>
						<hr>
						<br> <br>
					</div>
				</div>
			</div>
			<!-- /.container-fluid -->
		</div>
		<!-- /#page-wrapper -->
	</div>
	<!-- /#wrapper -->
<script src="web-files-new/js/scriptsProcesso.js"></script>
</body>
</html>