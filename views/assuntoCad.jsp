<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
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
							<i class="fa fa-fw fa-inbox"></i> Assunto <small>Cadastro</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">


					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								 ${mensagem}
							</p>
						</div>
					</c:if>


					<div class="col-sm-12">

						<form class="form-horizontal" method="post" id="form-assunto" action="sistema?page=assunto">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados do cadastro</p>

							<div class="form-group">
                            <label class="col-sm-2 control-label">Assunto:</label>
                            <div class="col-sm-5">
                                <select class="form-control input-sm" name="assunto"
                                        id="assunto">
                                    <option value="">--</option>
                                    <c:forEach var="assunto" items="${assuntoList}">
                                         <c:choose>
                                            <c:when test="${assunto.idAssunto==182}">

                                                <option selected="selected"
                                                        value="${assunto.idAssunto}">${assunto.descricao}</option>

                                            </c:when>
                                            <c:otherwise>

                                                <option value="${assunto.idAssunto}">${assunto.descricao}</option>

                                            </c:otherwise>
                                        </c:choose>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Descrição:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="Assunto">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Fluxo:</label>
								<div class="col-sm-5">
									<input type="text" name="fluxo" class="form-control input-sm"
										placeholder="Somente código dos setores separados com vírgula">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Lista de setores:</label>
								<div class="col-sm-10">
									<ol class="breadcrumb">
										<c:forEach var="setores" items="${setores}">
											<li><a href="#"># ${setores.idSL} - ${setores.descricao}</a></li>
										</c:forEach>
									</ol>
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Cadastrar Assunto</button>
								</div>
							</div>

						</form>

						<p class="breadcrumb-ged">Listagem dos assuntos cadastrados</p>
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th>Descrição</th>
									<th class="col-sm-1 text-center">Fluxo</th>
									<th class="col-sm-1 text-center">Status</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="dados" items="${dadosList}">
									<tr>
										<td>${dados.descricao}</td>
										<td class="col-sm-1 text-center">
											<button class="btn btn-default btn-xs" type="submit" data-placement="top"
												data-hover="tooltip" title="Fluxo do assunto: ${dados.descricao}" data-toggle="modal"
												data-target="#myModal" data-value="${dados.idAssunto}" id="fluxoAssunto">
												<i class="fa fa-exchange"></i> Visualizar
											</button>
										</td>
										<td class="col-sm-1 text-center"><c:choose>
												<c:when test="${dados.status == 1}">
													<p class="label label-success">Ativo</p>
												</c:when>
												<c:when test="${dados.status == 0}">
													<p class="label label-danger">Inativo</p>
												</c:when>
											</c:choose></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>

						<hr>

						<br>
					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->



	<!-- Modal -->
	<div class="modal fade bs-example-modal-lg" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel" id="myModal">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">Fluxo do assunto</h4>
				</div>
				<div class="modal-body">
					<div id="conteudoFluxoAssunto"></div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

</body>

</html>
