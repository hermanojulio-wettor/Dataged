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
							<i class="fa fa-fw fa-inbox"></i> Subassunto <small>Atualização</small>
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

						<form class="form-horizontal" method="post" id="form-assunto"
							action="sistema?page=subassunto">
							<input type="hidden" name="action" value="atualizar"> <input
								type="hidden" name="registro" value="${dados.id}">

							<p class="breadcrumb-ged">Dados do cadastro</p>



							<div class="form-group">
								<label class="col-sm-3 control-label">Descrição Subassunto:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao"
										style='text-transform: uppercase'
										class="form-control input-sm" value="${dados.descricao}">
								</div>
							</div>

												
							
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Assunto Vinculado:</label>
									<div class="col-sm-5">
	                               	   <select class="form-control input-sm" name="assunto" id="assunto">
		                                    <option value="">--</option>
		                                    <c:forEach var="assunto" items="${assuntoList}">
		                                         <c:choose>
		                                            <c:when test="${assunto.idAssunto==dados.idAssunto}">
		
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
							

							<hr>
							<div class="form-group">
							<label class="col-sm-3 control-label">&nbsp;</label>
								<div class="col-sm-6">
									<button class="btn btn-success btn-sm" type="submit">Atualizar</button>
								</div>
							</div>

						</form>

						<br>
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

</body>

</html>
