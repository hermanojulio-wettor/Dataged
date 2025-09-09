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
			<div class="row">
				<div class="col-lg-12">
					<h3 class="page-header">
						<i class="fa fa-fw fa-search"></i> Consulta jurisprudência
					</h3>
				</div>
			</div>

			<div class="row">
				<c:if test="${not empty mensagem}">
					<div class="alerta animated bounceInRight">
						<p class="alerta-fechar text-right">×</p>
						<p class="alerta-mensagem">
							<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
							${mensagem}
						</p>
					</div>
				</c:if>

				<div class="col-md-12">


					<p class="breadcrumb-ged">Consulta completa de jurisprudências</p>
					<br>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=consulta">
							<input type="hidden" name="action" value="consultarJurisprudencia">
							
							<div class="form-group">
								<label class="col-sm-2 control-label">CPF/CNPJ:</label>
								<div class="col-sm-3">
		    	
									<input type="text" style='text-transform: uppercase'
											name="cpfCnpj" id="cpfCnpj"
											class="form-control input-sm cpfMask"
											placeholder="Defina o tipo" readonly="readonly">
  
								</div>
								<div class="col-sm-4">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#consultaRequerente"> <span
										class="glyphicon glyphicon-search"></span> Pesquisar
									</a> 
<%-- 									<c:if test="${fn:contains(permissoesPerfil, 14)}"> --%>
<!-- 									<a class="btn btn-default btn-sm" data-toggle="modal" -->
<!-- 										data-target="#novoRequerente" id="clienteCadAjaxButton"> <span -->
<!-- 										class="glyphicon glyphicon-inbox"></span> Novo -->
<!-- 									</a> -->
<%-- 									</c:if> --%>
<!-- 									<a class="btn btn-default btn-sm" id="clienteCadLimpar"> <span -->
<!--                                     	class="glyphicon glyphicon-ban-circle"></span> Limpar -->
<!--                             		</a> -->
								</div>
								<div>
    <input
      type="checkbox"
      id="codificação"
      name="interesse"
      value="codificação" />
    <label for="prospect"> Prospect </label>

    <input type="checkbox" id="música" name="interesse" value="música" />
    <label for="terceiro"> Terceiro </label>
  </div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Nome/RazãoSocial:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="nomeRequerente" name="nomeRequerente" class="form-control input-sm"
										placeholder="Confirme OAB/CPF/CNPJ acima" readonly>
									<input type="hidden" id="nomeRequerenteHidden" name="representante">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Marca:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="marca" name="marca" class="form-control input-sm"
										placeholder="Marca">
									
								</div>
							</div>
							
							<div class="form-group">
                               <label class="col-sm-2 control-label">Tipo/Classe:</label>
                               <div class="col-sm-5">
                                   <select class="form-control input-sm" name="tipoDoc"
                                           id="selectSubtipo">
                                       <option value="">--</option>
                                       <c:forEach var="tipo" items="${listTipo}">
                                           <option value="${tipo.idTipo}">${tipo.idTipo} - ${tipo.descricaoTipo}</option>
                                       </c:forEach>
                                   </select>
                               </div>
                           </div>

                            <div class="form-group">
                                <label class="col-sm-2 control-label">Subtipo/Subclasse:</label>
                                <div class="col-sm-5">
                                    <select class="form-control input-sm" name="subTipoDoc"
                                            id="subtipos">
                                        <option>--</option>
                                    </select>
                                </div>
                            </div>
                            
							<div class="form-group">
								<label class="col-sm-2 control-label">Conteúdo OCR:</label>
								<div class="col-sm-6">
									<input type="text" name="ocr" class="form-control input-sm"
										placeholder="Conteúdo OCR de documento">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Observação/Notas:</label>
								<div class="col-sm-6">
									<input type="text" name="notas" class="form-control input-sm"
										placeholder="Observação/Notas do Documento">
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-10 col-sm-offset-2">
									<button class="btn btn-primary" type="submit">
										&nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
									</button>
								</div>
							</div>

						</form>

					</div>


				</div>
			</div>

			<br> <br>


		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->
<div class="modal fade" id="consultaRequerente" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<i class="fa fa-search"></i> Consulta requerente
					</h4>
				</div>
				<div class="modal-body form-horizontal">

					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								id="nomeRequerenteConsult" name="requerenteModal"
								class="form-control input-sm"
								placeholder="Digite o Nome ou Razão Social">
						</div>
					</div>
					<p class="breadcrumb-ged">Resultado</p>
					<div id="conteudoAjaxModal">Digite para carregar os
						requerentes</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default btn-sm"
						data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="novoRequerente" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<span class="fa fa-inbox"></span> Novo Requerente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
			</div>
		</div>

	</div>





</body>

</html>