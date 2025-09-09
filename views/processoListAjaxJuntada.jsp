<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<c:choose>
	<c:when test="${empty juntadaList}">
		<div class="text-center">
			<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
			Nenhuma juntada encontrada para esse processo!
		</div>
	</c:when>
	<c:otherwise>
		<table class="table table-striped table-hover table-dois">
			<thead>
				<tr>
					<th>Id</th>
					<th>Processo Origem</th>
					<th>Processo Destino</th>				
					<th>Usuário</th>
					<th>Data Juntada</th>
					<th class="text-center">Ação</th>
				</tr>
			</thead>
			<tbody>

				<c:forEach var="dados" items="${juntadaList}">

					<tr>
						<td>${dados.idMesclagem}</td>
						<td><a href="sistema?page=processo&action=${view}&registro=${dados.numProOri}">${dados.numeroOri}</a></td>					
						<td><a href="sistema?page=processo&action=${view}&registro=${dados.numProDes}">${dados.numeroDes}</a></td>
						<td>${dados.emailRes}</td>											
						<td>${dados.dataTextIni}</td>
						<td class="text-center">
							<c:choose>
														<c:when
															test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
							<div class="btn-group">
								<button type="button"
									class="btn btn-default btn-xs dropdown-toggle"
									data-toggle="dropdown">
									&nbsp<i class="fa fa-bars"></i>&nbsp
								</button>
								
								<ul class="dropdown-menu">									
									
									<li>
									
																<button
																	class="btn btn-default btn-sm btn-block btn-menu"
																	type="submit" data-placement="top" data-hover="tooltip"
																	title="Desativar Juntada" data-toggle="modal"
																	data-target="#modalJuntada"
																	data-juntada="${dados.idMesclagem}"
																	data-user="${dados.emailRes}" data-process="${numPro}"
																	data-value="${dados.idMesclagem}"
																	id="desativarJuntada">
																	<i class="fa fa-ban"></i> Desativar Juntada
																</button>
									</li>
									
								</ul>
								
							</div>
							</c:when>
									</c:choose>
						</td>
					</tr>
				</c:forEach>

			</tbody>
		</table>

	</c:otherwise>
</c:choose>
