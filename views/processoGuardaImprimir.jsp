<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body onload="window.print();">



				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> Lista de processos
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">


					<div class="col-sm-12">



						<c:choose>
							<c:when test="${empty dadosList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br> Nenhum resultado
									encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>


								<table class="table table-striped table-hover">
									<thead>
										<tr>
											<th>Documento</th>
											<th>Requerente</th>
											<th>Assunto</th>
											<th class="col-sm-1 text-center">StatusPro</th>
											<th class="col-sm-1 text-center">Data Início</th>
										</tr>
									</thead>
									<tbody>

										<c:forEach var="dados" items="${dadosList}">

											<tr>
												<td>${dados.numero}</td>
												<td>${dados.nomeCli}</td>
												<td>${dados.descAssunto}</td>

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
															<span class="label label-danger">Arquivo Permanente</span>
														</c:when>
													</c:choose></td>

												<td class="col-sm-1 text-center">${dados.dataTextIni}</td>

											
											</tr>

										</c:forEach>

									</tbody>
								</table>


								<br>

							</c:otherwise>
						</c:choose>
						<br>

					</div>


				</div>


			

</body>

</html>
