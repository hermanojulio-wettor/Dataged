<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>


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
					<th class="text-center" colspan="4"
						style="border-right: #ccc solid 2px;">Enviado</th>
					<th class="text-center" colspan="3"
						style="border-right: #ccc solid 2px;">Recebido</th>
					<th class="text-center" colspan="2">Situação/Despacho</th>
				</tr>
				<tr>
					<th class="text-center">Tipo</th>
					<th class="text-center">Local</th>
					<th class="text-center">Data/Hora</th>
					<th class="text-center" style="border-right: #ccc solid 2px;">Usuário</th>

					<th class="text-center">Local</th>
					<th class="text-center">Data/Hora</th>
					<th class="text-center" style="border-right: #ccc solid 2px;">Usuário</th>

					<th class="text-center">Status</th>
					<th class="text-center">Ações</th>
				</tr>
			</thead>
			<tbody>

				<c:forEach var="dados" items="${tramiList}">

					<tr>
						<td class="text-center"><c:choose>
								<c:when test="${dados.statusMov == 0}">TRA</c:when>
								<c:when test="${dados.statusMov == 1}">MOV</c:when>
							</c:choose></td>
						<td class="text-center">${dados.locTramiDesc}&nbsp</td>
						<td class="text-center"><fmt:formatDate
								value="${dados.dataTrami}" type="date"
								pattern="dd/MM/yyyy HH:mm" /></td>
						<td class="text-center" style="border-right: #ccc solid 2px;">${dados.usuTrami}&nbsp</td>

						<td class="text-center">${dados.locRecDesc}&nbsp</td>
						<td class="text-center"><fmt:formatDate
								value="${dados.dataRec}" type="date" pattern="dd/MM/yyyy HH:mm" /></td>
						<td class="text-center" style="border-right: #ccc solid 2px;">${dados.usuRec}&nbsp</td>


						<td class="text-center"><c:choose>
								<c:when test="${dados.flagTrami == 0}">
									<span class="label label-default">Aguardando receber</span>
								</c:when>
								<c:when test="${dados.flagTrami == 1}">
									<span class="label label-default">Em análise</span>
								</c:when>
								<c:when test="${dados.flagTrami == 2}">
									<span class="label label-default">Enviado/Ñ recebido</span>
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
									<c:choose>
										<c:when test="${empty dadosProc.numero}">

											<c:choose>
												<c:when test="${dados.flagTrami == 8}">
													<c:if test="${fn:contains(permissoesPerfil, 58)}">
														<li>
															<button class="btn btn-default btn-sm btn-block btn-menu"
																type="submit" data-placement="top" data-hover="tooltip"
																title="Ativar" data-toggle="modal"
																data-target="#modalConfirmAtivar"
																data-local="${dados.locTramiDesc}"
																data-user="${dados.usuTrami}" data-process="${numpro}"
																data-value="${dados.idGedTramita}" id="ativarTramiMovi">
																<i class="fa fa-check"></i> Ativar tramitação
															</button>
														</li>
													</c:if>
												</c:when>
												
												
												<c:otherwise>

													<c:if test="${fn:contains(permissoesPerfil, 54)}">
														<li>
															<button class="btn btn-default btn-sm btn-block btn-menu"
																type="submit" data-placement="top"
																data-number="${number}" data-process="${process}"
																data-value="${dados.idGedTramita}" data-hover="tooltip"
																title="Visualizar" data-toggle="modal"
																data-target=".tempPdf" id="tempPdf">
																<i class="fa fa-file-pdf-o"></i> Exibir
															</button>
														</li>
													</c:if>

													<c:if test="${fn:contains(permissoesPerfil, 55)}">
														<li>
															<button class="btn btn-default btn-sm btn-block btn-menu"
																type="submit" data-placement="top" data-hover="tooltip"
																title="Desativar" data-toggle="modal"
																data-target="#modalConfirmDesativar"
																data-local="${dados.locTramiDesc}"
																data-user="${dados.usuTrami}" data-process="${numpro}"
																data-value="${dados.idGedTramita}"
																id="desativarTramiMovi">
																<i class="fa fa-ban"></i> Desativar tramitação
															</button>
														</li>
													</c:if>


												</c:otherwise>
											</c:choose>

										</c:when>
										<c:otherwise>

											<c:choose>
												<c:when test="${dados.flagTrami == 8}">

													<c:if test="${fn:contains(permissoesPerfil, 58)}">
														<li>
															<button class="btn btn-default btn-sm btn-block btn-menu"
																type="submit" data-placement="top" data-hover="tooltip"
																title="Ativar" data-toggle="modal"
																data-target="#modalConfirmAtivar"
																data-local="${dados.locTramiDesc}"
																data-user="${dados.usuTrami}"
																data-process="${dadosProc.numPro}"
																data-value="${dados.idGedTramita}" id="ativarTramiMovi">
																<i class="fa fa-check"></i> Ativar tramitação
															</button>
														</li>
													</c:if>

												</c:when>
												<c:otherwise>
													<c:if test="${fn:contains(permissoesPerfil, 54)}">
														<li>
															<button class="btn btn-default btn-sm btn-block btn-menu"
																type="submit" data-placement="top"
																data-number="${dadosProc.numero}"
																data-process="${dadosProc.numPro}"
																data-value="${dados.idGedTramita}" data-hover="tooltip"
																title="Visualizar" data-toggle="modal"
																data-target=".tempPdf" id="tempPdf">
																<i class="fa fa-file-pdf-o"></i> Exibir
															</button>
														</li>
													</c:if>
													<c:if test="${fn:contains(permissoesPerfil, 55)}">
														<li>
															<button class="btn btn-default btn-sm btn-block btn-menu"
																type="submit" data-placement="top" data-hover="tooltip"
																title="Desativar" data-toggle="modal"
																data-target="#modalConfirmDesativar"
																data-local="${dados.locTramiDesc}"
																data-user="${dados.usuTrami}"
																data-process="${dadosProc.numPro}"
																data-value="${dados.idGedTramita}"
																id="desativarTramiMovi">
																<i class="fa fa-ban"></i> Desativar tramitação
															</button>
														</li>
													</c:if>


												</c:otherwise>
											</c:choose>

										</c:otherwise>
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

<!-- =============================== FLUXO GRAFICO =============================== -->
<!-- The modal -->
<div class="modal fade" id="largeShoes" tabindex="-1" role="dialog"
	aria-labelledby="modalLabelLarge" aria-hidden="true">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">

			<div class="modal-header">
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
				<h4 class="modal-title" id="modalLabelLarge">Fluxo Gráfico</h4>
			</div>

			<div class="modal-body">

				<div class="col-sm-12">
					<p class="text-center">Tramitação do documento</p>
					<h4 class="text-center">
						Legenda: &nbsp <i class="fa fa-caret-square-o-right"
							style="color: #2e6da4;"></i> Início &nbsp&nbsp <i
							class="fa fa-square-o" style="color: #f0ad4e;"></i> Aberto
						&nbsp&nbsp <i class="fa fa-check-square-o" style="color: #4cae4c;"></i>
						Concluído &nbsp&nbsp <i class="fa fa-long-arrow-right"
							style="color: #2e6da4;"></i> Sequência
					</h4>
					<hr>

					<c:forEach var="dados" items="${fluxoList}">

						<div class="flux-box">
							<div class="flux-ini">

								<c:if test="${dados.sequencial == 1}">
									<i class="fa fa-caret-square-o-right fa-2x info-ini"
										data-placement="top" data-hover="tooltip" title="Início"></i>
								</c:if>


								<c:choose>
									<c:when test="${dados.flagTrami == 0}">
										<i class="fa fa-square-o fa-2x info-aberto pull-right"
											data-placement="top" data-hover="tooltip" title="Aberto"></i>
									</c:when>
									<c:when test="${dados.flagTrami == 1}">
										<i class="fa fa-square-o fa-2x info-aberto pull-right"
											data-placement="top" data-hover="tooltip" title="Aberto"></i>
									</c:when>
									<c:when test="${dados.flagTrami == 2}">
										<i class="fa fa-square-o fa-2x info-aberto pull-right"
											data-placement="top" data-hover="tooltip" title="Aberto"></i>
									</c:when>
									<c:when test="${dados.flagTrami == 8}">
										<i
											class="fa fa-check-square-o fa-2x info-concluido pull-right"
											data-placement="top" data-hover="tooltip" title="Concluído"></i>
									</c:when>
									<c:when test="${dados.flagTrami == 9}">
										<i
											class="fa fa-check-square-o fa-2x info-concluido pull-right"
											data-placement="top" data-hover="tooltip" title="Concluído"></i>
									</c:when>
								</c:choose>



								<p class="text-center">
									<b>${dados.locTramiDesc}</b>&nbsp
								</p>
								<p class="text-center">
									<fmt:formatDate value="${dados.dataTrami}" type="date"
										pattern="dd/MM/yyyy HH:mm" />
								</p class="text-center">
								<p class="text-center">
									<small>${dados.usuTrami}</small>&nbsp
								</p>
							</div>


							<c:if test="${dados.sequencial != sequencial}">
								<i class="fa fa-long-arrow-right seta"></i>
							</c:if>



							<c:choose>
								<c:when test="${dados.flagTrami == 0}">
									<i class="fa fa-long-arrow-right seta"></i>
								</c:when>
								<c:when test="${dados.flagTrami == 1}">
									<i class="fa fa-long-arrow-right seta"></i>
								</c:when>
								<c:when test="${dados.flagTrami == 2}">
									<i class="fa fa-long-arrow-right seta"></i>
								</c:when>
							</c:choose>

						</div>

					</c:forEach>



				</div>
			</div>


			<div class="modal-footer" style="display: flow-root;">
				<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
			</div>

		</div>
	</div>
</div>