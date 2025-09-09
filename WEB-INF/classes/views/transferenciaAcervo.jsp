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
	<div id="wrapper">

		<%@ include file="//includes/navbar.jsp"%>

		<div id="page-wrapper">

			<div class="container-fluid">


				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-retweet"></i> Transferência de acervo
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">${mensagem}</p>
						</div>
					</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=consulta">
							<input type="hidden" name="action" value="transferenciaAcervo">

							<p class="breadcrumb-ged">Dados para consulta</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nº DO PROCESSO:</label>
								<div class="col-sm-4">
									<input type="text" name="numero" class="form-control input-sm"
										placeholder="Processo">
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label"></label>
								<div class="col-sm-4">
									<button class="btn btn-primary" type="submit">Pesquisar
									</button>
								</div>
							</div>



						</form>

						<p class="breadcrumb-ged">Listagem</p>

						<br>
						<div class="col-sm-12">
							<button class="btn btn-primary pull-left"
								onclick="printdiv('content');">
								<i class="fa fa-fw fa-print"></i> Imprimir
							</button>

							<script type="text/javascript">
								function printdiv(printpage) {
									var headstr = "<html><head><title></title></head><body>";
									var footstr = "</body>";
									var newstr = document.all.item(printpage).innerHTML;
									var oldstr = document.body.innerHTML;
									document.body.innerHTML = headstr + newstr
											+ footstr;
									window.print();
									document.body.innerHTML = oldstr;
									return false;
								}
							</script>
						</div>
						
						<br> <br> <br>
						
						<div class="col-sm-12" id="content">
							<div style="border: 1px dashed #ccc; padding: 15px 15px;">
								<c:choose>
									<c:when test="${empty arquivoList}">
										<div class="text-center">
											<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
											Nenhum resultado encontrado para a pesquisa realizada!
										</div>
									</c:when>
									<c:otherwise>

										<h3>GUIA DE TRANSFERÊNCIA OU EMPRÉSTIMO DE DOCUMENTOS</h3>


										<p>
											LOCALIZAÇÃO: <b>${arquivoList[0].enderecoGuarda}</b>
										</p>
										<p>
											LOCAL: <b>${arquivoList[0].local}</b>
										</p>
										<p>
											PROCESSO: <b>${arquivoList[0].processo}</b>
										</p>
										<p>
											ASSUNTO: <b>${arquivoList[0].assunto}</b>
										</p>

										<hr>

										<table class="table table-striped table-hover">
											<thead>
												<tr>
													<th>Nome</th>
													<th>Versão</th>
													<th>tamanho</th>
													<th>Páginas</th>
													<th>Data</th>
												</tr>
											</thead>
											<tbody>
												<c:forEach var="dados" items="${arquivoList}">
													<tr>
														<td>${dados.fileName}</td>
														<td>${dados.versao}</td>
														<td>${dados.fileSizeMb}</td>
														<td>${dados.paginas}</td>
														<td><fmt:formatDate value="${dados.dataCadastro}"
																type="date" pattern="dd/MM/yyyy HH:mm" /></td>
													</tr>
												</c:forEach>
											</tbody>
										</table>
									</c:otherwise>
								</c:choose>
							</div>
						</div>
						<br>

					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


</body>

</html>
