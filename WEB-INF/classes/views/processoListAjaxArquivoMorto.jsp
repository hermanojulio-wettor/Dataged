<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<c:choose>
	<c:when test="${empty arquivoMortoList}">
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

				<c:forEach var="dados" items="${arquivoMortoList}">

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
										<button class="btn btn-default btn-sm btn-block btn-menu"
											data-placement="top" data-hover="tooltip"
											title="Visualizar Documento ${dados.fileName}"
											data-value="${dados.idArqDoc}" data-file="${dados.hash}"
											data-name="${dados.fileName}" id="arqProMorto">
											<i class="fa fa-file-o"></i> Visualizar Documento
										</button>
									</li>
									


									<c:choose>
										<c:when test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
																																	
											<li>
												<form action="sistema?page=processo" method="post">
													<input type="hidden" name="action" value="ativarDoc">
													<input type="hidden" name="registro"
														value="${dados.id}"> <input type="hidden"
														name="processo" value="${dadosProc.numero}">
													<button class="btn btn-default btn-sm btn-block btn-menu"
														type="submit" data-placement="top" data-hover="tooltip"														
														title="Ativar Documento">
														<i class="fa fa-check"></i> Ativar Documento
													</button>
												</form>
											</li>
										</c:when>
									</c:choose>


								</ul>
							</div>
						</td>
					</tr>
				</c:forEach>

			</tbody>
		</table>

	</c:otherwise>
</c:choose>
