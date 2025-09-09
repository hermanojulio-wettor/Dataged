<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<c:choose>
	<c:when test="${empty dadosList}">
		<div class="text-center">
			<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
			Nenhum registro encontrado!
		</div>
	</c:when>
	<c:otherwise>

		<table class="table">
			<thead>
				<tr>
					<th>Documento</th>
					<!-- <th>Requerente</th> -->
					<th>Assunto</th>
					<th class="col-sm-1 text-center">Abertura</th>
					<th class="col-sm-1 text-center">Recebido</th>
					<th class="col-sm-1 text-center">Dias</th>
					<th class="col-sm-1 text-center">Ação</th>
				</tr>
			</thead>
			<tbody class='borderless'>
				<c:forEach items="${dadosList}" var="dados" varStatus="i">
					<c:choose>
						<c:when test="${i.count % 2 == 0}">
							<c:set var='cor' value='#EEEEEE' />
						</c:when>
						<c:otherwise>
							<c:set var='cor' value='#FFFFFF' />
						</c:otherwise>
					</c:choose>

					<c:choose>
						<c:when test="${dados.flagTrami == 0}">
							<c:set var='negrito' value='bold' />
						</c:when>
						<c:otherwise>
							<c:set var='negrito' value='normal' />
						</c:otherwise>
					</c:choose>

					<tr style="background: ${cor}; font-weight: ${negrito};">
						<td class="text-center"><c:if test="${dados.prioridade == 1}">
								<span class="fa fa-star" style="color: #f0ad4e;"></span>
							</c:if>${dados.numero}</td>
						<%-- <td>${dados.nomeCli}</td> --%>
						<td>${dados.descAssunto}</td>
						<td class="col-sm-1 text-center">${dados.dataTextIni}</td>
						<td class="col-sm-2 text-center"><fmt:formatDate
								value="${dados.dataRec}" type="date" pattern="dd/MM/yyyy HH:mm" /></td>
						</td>
						<td class="text-center">${dados.dias}</td>
						<td class="col-sm-1 text-center">
							<div class="btn-group">
								<button type="button"
									class="btn btn-default btn-xs dropdown-toggle"
									data-toggle="dropdown">
									&nbsp<i class="fa fa-bars"></i>&nbsp
								</button>
								<ul class="dropdown-menu">
									
									<li>
										<form action="sistema?page=processo" method="post">
											<input type="hidden" name="action" value="visualizarProcessoOnline">
											<input type="hidden" name="registro" value="${dados.numPro}">
											<input type="hidden" name="tramitacao" value="true">
											<input type="hidden" name="numPro" value="${dados.numPro}">
											<input type="hidden" name="processo" value="${dados.numero}">
											<input type="hidden" name="assunto" value="${dados.codAss}">
											<input type="hidden" name="idTrami"
												value="${dados.idGedTramita}"> <input type="hidden"
												name="flag" value="${dados.flagTrami}">
											<button class="btn btn-default btn-sm btn-block btn-menu"
												type="submit" data-placement="top" data-hover="tooltip"
												title="Visualizar processo: ${dados.numero}">
												<i class="fa fa-eye"></i>&nbsp Documentação Eletrônica
											</button>
										</form>
									</li>
									
								</ul>
							</div>

						</td>
					</tr>

					<tr style="background: ${cor}; font-weight: ${negrito};">
						<td colspan="5"><small>Último local:
								${dados.locTramiDesc} &nbsp-&nbsp <fmt:formatDate
									value="${dados.dataTrami}" type="date"
									pattern="dd/MM/yyyy HH:mm" /> &nbsp|&nbsp Enviado por:
								${dados.usuTrami} &nbsp|&nbsp <c:if test="${dados.codFase > 0}">
									<c:choose>
										<c:when
											test="${dados.qtdeDiasCorridos >= dados.qtdeDiasAviso && dados.qtdeDiasCorridos < dados.qtdeDiasVenc}">
											<i class="fa fa-flag fa-lg" style="color: #f0ad4e;"></i>
										</c:when>
										<c:when test="${dados.qtdeDiasCorridos >= dados.qtdeDiasVenc}">
											<i class="fa fa-flag fa-lg" style="color: #d9534f;"></i>
										</c:when>
										<c:otherwise>
											<i class="fa fa-flag fa-lg" style="color: #5cb85c;"></i>
										</c:otherwise>
									</c:choose>
									&nbspPrazo: ${dados.descricaoFase} &nbsp&nbsp
									Aviso: ${dados.dataAviso} &nbsp&nbsp
									Vencimento: ${dados.dataVenc} &nbsp&nbsp									
								</c:if>
						</small></td>
						<td colspan="1" class="col-sm-1 text-center">
							
						</td>
					</tr>

				</c:forEach>
			</tbody>
		</table>


		<%-- <div class="text-center">
			<b>${vlIni} - ${vlFim} de ${contador} &nbsp&nbsp|&nbsp&nbsp</b>
			<c:if test="${currentPage != 1}">
				<a
					href="sistema?page=workflow&action=${action}&tipo=${tipo}&abaNormal=${abaNormal}&abaAssunto=${abaAssunto}&abaFase=${abaFase}&abaUsuario=${abaUsuario}&abaLocal=${abaLocal}&paramPagination=true&pagina=${currentPage - 1}"
					class="btn btn-sm btn-default">Anterior</a>
			</c:if>
			<c:if test="${currentPage lt numberOfPages}">
				<a
					href="sistema?page=workflow&action=${action}&tipo=${tipo}&abaNormal=${abaNormal}&abaAssunto=${abaAssunto}&abaFase=${abaFase}&abaUsuario=${abaUsuario}&abaLocal=${abaLocal}&paramPagination=true&pagina=${currentPage + 1}"
					class="btn btn-sm btn-default">Próxima</a>
			</c:if>
		</div> --%>

	</c:otherwise>
</c:choose>