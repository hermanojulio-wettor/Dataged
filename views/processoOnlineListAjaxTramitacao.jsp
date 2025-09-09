<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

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
								value="${dados.dataRec}" type="date" pattern="dd/MM/yyyy HH:mm" /></td>
						<td class="text-center">${dados.usuRec}&nbsp</td>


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

													<c:choose>
														<c:when
															test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">

															<li>
																<button
																	class="btn btn-default btn-sm btn-block btn-menu"
																	type="submit" data-placement="top" data-hover="tooltip"
																	title="Ativar" data-toggle="modal"
																	data-target="#modalConfirmAtivar"
																	data-local="${dados.locTramiDesc}"
																	data-user="${dados.usuTrami}" data-process="${numpro}"
																	data-value="${dados.idGedTramita}" id="ativarTramiMovi">
																	<i class="fa fa-check"></i> Ativar tramitação
																</button>
															</li>

														</c:when>
													</c:choose>


												</c:when>
												<c:otherwise>
													<li>
														<button class="btn btn-default btn-sm btn-block btn-menu"
															type="submit" data-placement="top"
															data-number="${number}" data-process="${process}"
															data-value="${dados.idGedTramita}" data-hover="tooltip"
															title="Visualizar" data-toggle="modal"
															data-target=".tempPdf" id="tempPdf">
															<i class="fa fa-file-pdf-o"></i> Visualizar PDF
														</button>
													</li>

													<c:choose>
														<c:when
															test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
															<li>
																<button
																	class="btn btn-default btn-sm btn-block btn-menu"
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
														</c:when>
													</c:choose>


												</c:otherwise>
											</c:choose>

										</c:when>
										<c:otherwise>

											<c:choose>
												<c:when test="${dados.flagTrami == 8}">

													<c:choose>
														<c:when
															test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
															<li>
																<button
																	class="btn btn-default btn-sm btn-block btn-menu"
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

														</c:when>
													</c:choose>

												</c:when>
												<c:otherwise>
													<li>
														<button class="btn btn-default btn-sm btn-block btn-menu"
															type="submit" data-placement="top"
															data-number="${dadosProc.numero}"
															data-process="${dadosProc.numPro}"
															data-value="${dados.idGedTramita}" data-hover="tooltip"
															title="Visualizar" data-toggle="modal"
															data-target=".tempPdf" id="tempPdf">
															<i class="fa fa-file-pdf-o"></i> Visualizar PDF
														</button>
													</li>
													<c:choose>
														<c:when
															test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
															<li>
																<button
																	class="btn btn-default btn-sm btn-block btn-menu"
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
														</c:when>
													</c:choose>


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