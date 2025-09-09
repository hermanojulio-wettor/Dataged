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


	<div class="container-fluid">


		<div class="col-sm-12">

			<h1>Listagem e arquivos</h1>

			<div class="col-sm-12">


				<p class="breadcrumb-ged">
					Listagem <span class="pull-right">Total de registros: <b>${contador}</b>
						&nbsp|&nbsp Tamanho total dos registros: <b>${totalMegas}</b>
						&nbsp|&nbsp Total de páginas dos registros: <b>${totalPaginas}</b>
					</span>
				</p>

				<div id="visualizarDoc" style="display: none;">
					<br> Arquivo: <b class="nomeArquivo"></b>
					<button class="btn btn-default btn-xs pull-right"
						id="voltarListaArq">
						<i class="fa fa-angle-double-left "></i> Voltar para lista
					</button>
					<hr>
					<div id="viewArq" class="text-center"></div>
				</div>

				<div id="listaDeDocs">


					<c:choose>
						<c:when test="${empty arquivoList}">
							<div class="text-center">
								<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
								Nenhum arquivo encontrado para esse processo!
							</div>
						</c:when>
						<c:otherwise>
							<table class="table table-striped table-hover table-dois">
								<thead>
									<tr>
										<th>Processo</th>
										<th>Arquivo</th>
										<th class="text-center">Versão</th>
										<th class="text-center">Tamanho</th>
										<th class="text-center">Páginas</th>
										<th>Setor/Usuário</th>
										<th>Tipo/Subtipo</th>
										<th class="text-center">Data</th>
									</tr>
								</thead>
								<tbody>

									<c:forEach var="dados" items="${arquivoList}">

										<tr>
											<td><a
												href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.processo}&assunto=${dados.codAss}&flag=1">${dados.processo}</a></td>
											<td>${dados.fileName}</td>
											<td class="text-center">${dados.versao}</td>
											<td class="text-center">${dados.fileSizeMb}</td>
											<td class="text-center"><c:choose>
													<c:when test="${dados.paginas == 0}">--</c:when>
													<c:otherwise>${dados.paginas}</c:otherwise>
												</c:choose></td>
											<td>${dados.setor}/${dados.usuario}</td>
											<td>${dados.codTipoDesc}/${dados.codSubTipoDesc}</td>
											<td class="text-center"><fmt:formatDate
													value="${dados.dataCadastro}" type="date"
													pattern="dd/MM/yyyy HH:mm" /></td>

										</tr>
									</c:forEach>

								</tbody>
							</table>

							<div class="text-center">
						</c:otherwise>
					</c:choose>
				</div>

				<br>

			</div>

		</div>


	</div>




</body>

</html>
