<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<c:choose>
	<c:when test="${empty arquivoList}">
		<div class="text-center">
			<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br> Nenhum arquivo encontrado
			para esse processo!
		</div>
	</c:when>
	<c:otherwise>
		<table class="table table-striped table-hover table-dois table-responsive">
			<thead>
				<tr>
					<th>Evento</th>
					<th>Arquivo</th>
					<th class="text-center">Versão</th>
					<th class="text-center">Tamanho</th>
					<th class="text-center">Páginas</th>
					<th>Setor/Usuário</th>
					<th>Tipo/Subtipo</th>
					<th class="text-center">Data</th>
					<th class="text-center">Ass Digital</th>
					<th class="text-center">Ação</th>
				</tr>
			</thead>
			<tbody>

				<c:forEach var="dados" items="${arquivoList}" varStatus="theCount">

					<tr>
						<td><c:out value="${theCount.count}" /></td>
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
						<td>${dados.setor}/${dados.email}</td>
						<td>${dados.codTipoDesc}/${dados.codSubTipoDesc}</td>
						<td class="text-center">
							<fmt:formatDate pattern="dd/MM/yyyy HH:mm" value="${dados.dataCadastro}" />
						</td>

						<td class="text-center"> <c:choose>
								<c:when test="${dados.assinatura != null }">
									<c:if test="${dados.countSelos > 0}">
										${dados.countSelos}
									</c:if>
									<i style="color: green" class="fa fa-check fa-1x" data-hover="tooltip" title="Assinado"></i>
								</c:when>
								<c:otherwise>
									--<!-- <i style="color: red" class="fa fa-exclamation-circle fa-1x" data-hover="tooltip" title="Pendente"></i> -->
								</c:otherwise>
							</c:choose>
						</td>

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
												data-value="${dados.idArqDoc}" data-file="${dados.hash}" data-name="${dados.fileName}"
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
												<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
													data-hover="tooltip" title="Download do Anexo ${dados.fileName}"
													data-value="${dados.idArqDoc}" data-file="${dados.hash}" data-name="${dados.fileName}"
													id="downloadAnexo">
													<i class="fa fa-download"></i> Download do Anexo
												</button>
											</form>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 61)}">
										<li>
											<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
												data-hover="tooltip" title="Visualizar comentários" data-toggle="modal"
												data-target=".tempPdf" data-number="${dadosProc.numero}" data-value="${dados.id}"
												id="openPdfObs">
												<i class="fa fa-file-pdf-o"></i> Visualizar Comentários
											</button>
										</li>
									</c:if>


									<c:if test="${fn:contains(permissoesPerfil, 62)}">
										<li>
											<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
												data-hover="tooltip" title="Enviar e-mail com anexo:  ${dados.fileName}"
												data-toggle="modal" data-target=".sendMail" data-file="${dados.hash}"
												data-name="${dados.fileName}" data-value="${dados.idArqDoc}"
												data-processo="${dadosProc.numero}" id="sendMail">
												<i class="fa fa-envelope-o"></i> Enviar por e-mail
											</button>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 63)}">
										<li>
											<form action="sistema?page=processo" method="post">
												<input type="hidden" name="action" value="editarDoc"> <input type="hidden"
													name="registro" value="${dados.id}">
												<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
													data-placement="top" data-hover="tooltip"
													title="Editar Tipo/Subtipo, Observações e Data">
													<i class="fa fa-pencil-square-o"></i> Editar Comentários Tipo/Subtipo
												</button>
											</form>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 64)}">
										<li>
											<form action="sistema?page=processo" method="post">
												<input type="hidden" name="action" value="editarOcr"> <input type="hidden"
													name="registro" value="${dados.id}">
												<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
													data-placement="top" data-hover="tooltip" title="Editar OCR">
													<i class="fa fa-pencil-square-o"></i> Editar OCR
												</button>
											</form>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 64) && fn:endsWith(dados.fileName, '.docx')}">
										<li>
											<form action="sistema?page=processo" method="post">
												<input type="hidden" name="action" value="editarConteudo"> <input type="hidden"
													name="registro" value="${dados.id}">
												<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
													data-placement="top" data-hover="tooltip" title="Editar Conteudo">
													<i class="fa fa-pencil-square-o"></i> Editar Conteúdo
												</button>
											</form>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 65)}">
										<li>
											<form action="sistema?page=processo" method="post">
												<input type="hidden" name="action" value="auditoria"> <input type="hidden"
													name="registro" value="${dados.id}"> <input type="hidden" name="processo"
													value="${dadosProc.numero}">
												<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
													data-placement="top" data-hover="tooltip" title="Auditoria">
													<i class="fa fa-file-o"></i> Auditoria
												</button>
											</form>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 66)}">
										<li>
											<form action="sistema?page=processo" method="post">
												<input type="hidden" name="action" value="desativarDoc"> <input type="hidden"
													name="registro" value="${dados.id}"> <input type="hidden" name="processo"
													value="${dadosProc.numero}">
												<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
													data-placement="top" data-hover="tooltip" title="Desativar Documento">
													<i class="fa fa-ban"></i> Desativar Documento
												</button>
											</form>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 96) && fn:endsWith(fn:toLowerCase(dados.fileName), '.pdf')}">
										<li>
											<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
												data-hover="tooltip" title="Enviar e-mail para assinar:  ${dados.fileName}"
												data-toggle="modal" data-target=".sendAssinar" data-file="${dados.hash}"
												data-name="${dados.fileName}" data-value="${dados.id}"
												data-processo="${dadosProc.numero}" id="sendMailProcArq"
												data-caminho="http://dataged-nuvem.dynns.com:3002/#/pades-signature/${fn:replace(dados.hash, '.pdf', '')}/${dirOrgao}">
												<i class="fa fa-envelope-o"></i> Assinatura Externa ICP/Brasil
											</button>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 97) && 
									(fn:endsWith(dados.fileName, '.docx') || fn:endsWith(dados.fileName, '.pdf'))}">
										<li>
											<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
													data-hover="tooltip" title="Setar selo"
													data-toggle="modal" data-target=".sendAssinarSelo" data-file="${dados.hash}"
													data-name="${dados.fileName}" data-value="${dados.id}"
													data-processo="${dadosProc.numPro}" id="sendAssinarSelo">
												<i class="fa fa-pencil-square-o"></i> Setar Selo Digital
											</button>
										</li>
									</c:if>

									<c:if test="${fn:contains(permissoesPerfil, 98) && 
									(fn:endsWith(dados.fileName, '.docx') || fn:endsWith(dados.fileName, '.pdf'))}">
										<li>
											<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
													data-hover="tooltip" title="Enviar e-mail para assinar:  ${dados.fileName}"
													data-toggle="modal" data-target=".sendAssinarSeloExterno" data-file="${dados.hash}"
													data-name="${dados.fileName}" data-value="${dados.id}"
													data-processo="${dadosProc.numPro}" id="sendAssinarSeloExterno"
													data-caminho="http://174.142.205.65:8080/dataged/setar-selo?dataFile=${dados.hash}&dataProcesso=${dadosProc.numPro}&dataUser="
													data-caminhosms="http://174.142.205.65:8080/dataged/add-selo?dataFile=${fn:replace(fn:replace(dados.hash, 'ged-', ''), '.pdf', '')}">
												<i class="fa fa-envelope-o"></i> Setar Selo Digital Externo
											</button>
										</li>
									</c:if>
									
									<c:if test="${fn:contains(permissoesPerfil, 98) && 
										(fn:endsWith(dados.fileName, '.docx') || fn:endsWith(dados.fileName, '.pdf'))}">
										<li>
											<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
													data-hover="tooltip" title="Listar emails de:  ${dados.fileName}"
													data-toggle="modal" data-target=".listEmailSelo" data-file="${dados.hash}"
													data-name="${dados.hash}" data-proc="${dadosProc.numPro}" id="listarEmailSelo">
												<i class="fa fa-envelope-square"></i> Listar Emails Enviados
											</button>
										</li>
									</c:if>

									<c:if
										test="${fn:contains(permissoesPerfil, 68) && fn:endsWith(dados.fileName, '.pdf')}">
										<li>
											<button class="btn btn-default btn-sm btn-block btn-menu"
												onclick="javascript:window.open('http://dataged-nuvem.dynns.com:3002/#/pades-signature/${fn:replace(dados.hash, '.pdf', '')}/${dirOrgao}')"
												type="button">
												<i class="fa fa-pencil-square"></i> Assinatura ICP/Brasil
											</button>
										</li>
									</c:if>

									<c:if test="${fn:endsWith(dados.fileName, '.pdf') && usuarioSessao.nivel == 81}">
										<li>
											<form action="sistema?page=validate" method="post">
												<input type="hidden" name="action" value="validate"> 
												<input type="hidden" name="registro" value="${dados.id}">
												<input type="hidden" name="filePath" value="${dados.hash}">
												<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
													data-placement="top" data-hover="tooltip" title="Validar Assinaturas">
													<i class="fa fa-file-o"></i> Validação PDF
												</button>
											</form>
										</li>
									</c:if>
									
									<c:if test="${fn:endsWith(dados.fileName, '.pdf') && usuarioSessao.nivel == 81}">
										<li>
											<form action="sistema?page=printer-friendly" method="post">
												<input type="hidden" name="action" value="convert"> 
												<input type="hidden" name="idArquivo" value="${dados.id}">
												<input type="hidden" name="filePath" value="${dados.hash}">
												<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
													data-placement="top" data-hover="tooltip" title="Modo Impressão">
													<i class="fa fa-file-o"></i> Modo Impressão
												</button>
											</form>
										</li>
									</c:if>
									
									<c:if test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
										<li>
											<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
													data-hover="tooltip" title="Código de Barras" data-idarq="${dados.id}"
													data-toggle="modal" data-target=".codigoBarra" data-file="${dados.hash}"
													data-name="${dados.hash}" data-proc="${dadosProc.numPro}" id="codigoBarras">
												<i class="fa fa-envelope-square"></i> Código de Barras
											</button>
										</li>
									</c:if>

								</ul>
							</div>
						</td>
					</tr>
				</c:forEach>

			</tbody>
		</table>

	</c:otherwise>
</c:choose>
