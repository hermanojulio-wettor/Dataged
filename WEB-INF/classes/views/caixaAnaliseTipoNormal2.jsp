<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<c:choose>
	<c:when test="${empty dadosList}">
		<div class="text-center">
			<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
			Nenhum resultado encontrado para a pesquisa realizada!
		</div>
	</c:when>
	<c:otherwise>

		<table class="table">
			<thead>
				<tr>
					<th class="col-sm-3 text-center">Origem</th>
					<th class="col-sm-3 text-center">Item</th>
					<th class="col-sm-1 text-center">Nº</th>
					<th class="col-sm-2 text-center">CNPJ</th>
					<th class="col-sm-1 text-center">Fornecedor</th>
					<th class="col-sm-1 text-center">Emissão</th>
					<th class="col-sm-5 text-center">Compra</th>
					<th class="col-sm-1 text-center">Vencimento</th>
					<th class="col-sm-1 text-center">Dias</th>
					<th class="col-sm-1 text-center">Status</th>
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
						<td class="col-sm-3 text-center">${dados.locTramiDesc}</td>
						<td class="col-sm-3 text-center">${dados.descAssunto}</td>
						<td class="col-sm-3 text-center">
							<c:if test="${dados.prioridade == 1}">
								<span class="fa fa-star" style="color: #f0ad4e;"></span>
							</c:if>${dados.numero}</td>	
							<c:otherwise> - </c:otherwise>						
						<td class="col-sm-3 text-center">${dados.cpfCnpjReq}</td>
						<td class="col-sm-3 text-center"  style="text-align: center">${dados.nomeCli}</td>						
						<td class="col-sm-1 text-center">${dados.dataTextIni}</td>
						<td class="col-sm-5 text-center">${dados.ordemCompra}</td>
						<td class="col-sm-1 text-center">${dados.dataTextFim}</td>
						<td class="text-center">${dados.dias}</td>
						<td class="col-sm-1 text-center"><c:choose>
														<c:when test="${dados.statusPro == 0}">
															<span class="label label-success">Aberto</span>
														</c:when>
														<c:when test="${dados.statusPro == 1}">
															<span class="label label-success">Andamento</span>
														</c:when>
														<c:when test="${dados.statusPro == 2}">
															<span class="label label-default">Arquivado</span>
														</c:when>
														<c:when test="${dados.statusPro == 9}">
															<span class="label label-danger">Arquivo
																Permanente</span>
														</c:when>
													</c:choose></td>
						<td class="col-sm-1 text-center">
							<div class="btn-group">
								<button type="button"
									class="btn btn-default btn-xs dropdown-toggle"
									data-toggle="dropdown">
									&nbsp<i class="fa fa-bars"></i>&nbsp
								</button>
								<ul class="dropdown-menu">
									<li>
										<form action="sistema?page=workflow" method="post">
											<input type="hidden" name="action" value="despachar">
											<input type="hidden" name="numPro" value="${dados.numPro}">
											<input type="hidden" name="processo" value="${dados.numero}">
											<input type="hidden" name="assunto" value="${dados.codAss}">
											<input type="hidden" name="prioridade"
												value="${dados.prioridade}"> <input type="hidden"
												name="idTrami" value="${dados.idGedTramita}"> <input
												type="hidden" name="sequencial" value="${dados.sequencial}">
											<input type="hidden" name="flag" value="${dados.flagTrami}">
											<button class="btn btn-default btn-sm btn-block btn-menu"
												type="submit" data-placement="top" data-hover="tooltip"
												title="Encaminhar esse processo: ${dados.numero}">
												<i class="fa fa-send"></i>&nbsp Encaminhar
											</button>
										</form>
									</li>
									<li>
										<form action="sistema?page=workflow" method="post">
											<input type="hidden" name="action" value="arquivar">
											<input type="hidden" name="numPro" value="${dados.numPro}">
											<input type="hidden" name="processo" value="${dados.numero}">
											<input type="hidden" name="assunto" value="${dados.codAss}">
											<input type="hidden" name="idTrami"
												value="${dados.idGedTramita}"> <input type="hidden"
												name="flag" value="${dados.flagTrami}">
											<button class="btn btn-default btn-sm btn-block btn-menu"
												type="submit" data-placement="top" data-hover="tooltip"
												title="Finalizar esse processo: ${dados.numero}">
												<i class="fa fa-hdd-o"></i>&nbsp Finalizar
											</button>
										</form>
									</li>
									<li>
										<form action="sistema?page=workflow" method="post">
											<input type="hidden" name="action" value="arquivarPermanente">
											<input type="hidden" name="numPro" value="${dados.numPro}">
											<input type="hidden" name="processo" value="${dados.numero}">
											<input type="hidden" name="assunto" value="${dados.codAss}">
											<input type="hidden" name="idTrami"
												value="${dados.idGedTramita}"> <input type="hidden"
												name="flag" value="${dados.flagTrami}">
											<button class="btn btn-default btn-sm btn-block btn-menu"
												type="submit" data-placement="top" data-hover="tooltip"
												title="Arquivar permanente esse processo: ${dados.numero}">
												<i class="fa fa-exclamation-circle"></i>&nbsp Enviar Arquivo
												Permanente
											</button>
										</form>
									</li>
									<li>
										<form action="sistema?page=fase" method="post">
											<input type="hidden" name="action" value="setarFase">
											<input type="hidden" name="numPro" value="${dados.numPro}">
											<input type="hidden" name="processo" value="${dados.numero}">
											<input type="hidden" name="idTrami"
												value="${dados.idGedTramita}"> <input type="hidden"
												name="sequencial" value="${dados.sequencial}"> <input
												type="hidden" name="flag" value="${dados.flagTrami}">
											<button class="btn btn-default btn-sm btn-block btn-menu"
												type="submit" data-placement="top" data-hover="tooltip"
												title="Despachar esse processo: ${dados.numero}">
												<i class="fa fa-bullhorn"></i>&nbsp; Prazo
											</button>
										</form>
									</li>
									<li>
										<form action="sistema?page=processo" method="post">
											<input type="hidden" name="action" value="visualizar">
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
												title="Visualizar e Movimentar esse processo: ${dados.numero}">
												<i class="fa fa-eye"></i>&nbsp Documentação Eletrônica
											</button>
										</form>
									</li>
									<li>
										<form action="sistema?page=workflow" method="post">
											<input type="hidden" name="action" value="juntada"> <input
												type="hidden" name="numPro" value="${dados.numPro}">
											<input type="hidden" name="processo" value="${dados.numero}">
											<input type="hidden" name="prioridade"
												value="${dados.prioridade}"> <input type="hidden"
												name="idTrami" value="${dados.idGedTramita}"> <input
												type="hidden" name="sequencial" value="${dados.sequencial}">
											<input type="hidden" name="flag" value="${dados.flagTrami}">
											<button class="btn btn-default btn-sm btn-block btn-menu"
												type="submit" data-placement="top" data-hover="tooltip"
												title="Juntada de processo">
												<i class="fa fa-files-o"></i>&nbsp Juntada
											</button>
										</form>
									</li>

								</ul>
							</div>

						</td>
					</tr>				

				</c:forEach>
			</tbody>
		</table>


		<div class="text-center">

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
		</div>

	</c:otherwise>
</c:choose>