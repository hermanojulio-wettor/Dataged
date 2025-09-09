<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<c:choose>
	<c:when test="${empty moviList}">
		<div class="text-center">
			<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
			Nenhuma movimentação encontrado para esse processo!
		</div>
	</c:when>
	<c:otherwise>
		<table class="table table-striped" style="font-size: 12px;">
			<thead>
				<tr>
					<th>Local</th>
					<th>Usuário</th>
					<th>Data/Hora</th>
					<th class="text-center col-sm-1">Ações</th>
				</tr>
			</thead>
			<tbody>

				<c:forEach var="dados" items="${moviList}">

					<tr>
						<td>${dados.locTramiDesc}&nbsp</td>
						<td>${dados.usuTrami}&nbsp</td>
						<td><fmt:formatDate value="${dados.dataRec}" type="date"
								pattern="dd/MM/yyyy HH:mm" /></td>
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
																	<i class="fa fa-ban"></i> Desativar movimentação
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
																	<i class="fa fa-ban"></i> Desativar movimentação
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