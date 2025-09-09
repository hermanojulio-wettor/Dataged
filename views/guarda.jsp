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
							<i class="fa fa-fw fa-inbox"></i> Guarda <small>cadastro
								dos espaços</small>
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

						<p class="breadcrumb-ged">Dados para cadastro</p>

						<!-- Nav tabs -->
						<ul class="nav nav-tabs" role="tablist">
							<li role="presentation" class="${guiaGalpao}"><a
								href="#galpao" aria-controls="galpao" role="tab"
								data-toggle="tab">Galpão</a></li>
							<li role="presentation" class="${guiaRua}"><a href="#rua"
								aria-controls="rua" role="tab" data-toggle="tab">Rua</a></li>
							<li role="presentation" class="${guiaBloco}"><a
								href="#bloco" aria-controls="bloco" role="tab" data-toggle="tab">Bloco</a></li>
							<li role="presentation" class="${guiaAndar}"><a
								href="#andar" aria-controls="andar" role="tab" data-toggle="tab">Andar</a></li>
							<li role="presentation" class="${guiaPalete}"><a
								href="#palete" aria-controls="palete" role="tab"
								data-toggle="tab">Pilha/Palete</a></li>
							<li role="presentation" class="${guiaCaixa}"><a
								href="#caixa" aria-controls="caixa" role="tab" data-toggle="tab">Caixa</a></li>
						</ul>

						<!-- Tab panes -->
						<div class="tab-content">


							<div role="tabpanel" class="tab-pane fade in ${guiaGalpao}"
								id="galpao">
								<form class="form-horizontal" method="post"
									action="sistema?page=guarda">
									<input type="hidden" name="action" value="cadastrarGalpao">
									<br>
									<p class="breadcrumb-ged">
										Dados para cadastro do(a) <b>galpão</b>
									</p>
									<%@ include file="guardaCad.jsp"%>
								</form>
							</div>


							<div role="tabpanel" class="tab-pane fade in ${guiaRua}" id="rua">
								<form class="form-horizontal" method="post"
									action="sistema?page=guarda">
									<input type="hidden" name="action" value="cadastrarRua">
									<br>
									<p class="breadcrumb-ged">
										Dados para cadastro do(a) <b>rua</b>
									</p>
									<%@ include file="guardaCad.jsp"%>
								</form>
							</div>


							<div role="tabpanel" class="tab-pane fade in ${guiaBloco}"
								id="bloco">
								<form class="form-horizontal" method="post"
									action="sistema?page=guarda">
									<input type="hidden" name="action" value="cadastrarBloco">
									<br>
									<p class="breadcrumb-ged">
										Dados para cadastro do(a) <b>bloco</b>
									</p>
									<%@ include file="guardaCad.jsp"%>
								</form>
							</div>


							<div role="tabpanel" class="tab-pane fade in ${guiaAndar}"
								id="andar">
								<form class="form-horizontal" method="post"
									action="sistema?page=guarda">
									<input type="hidden" name="action" value="cadastrarAndar">
									<br>
									<p class="breadcrumb-ged">
										Dados para cadastro do(a) <b>andar</b>
									</p>
									<%@ include file="guardaCad.jsp"%>
								</form>
							</div>


							<div role="tabpanel" class="tab-pane fade in ${guiaPalete}"
								id="palete">
								<form class="form-horizontal" method="post"
									action="sistema?page=guarda">
									<input type="hidden" name="action" value="cadastrarPalete">
									<br>
									<p class="breadcrumb-ged">
										Dados para cadastro do(a) <b>pilha/palete</b>
									</p>
									<%@ include file="guardaCad.jsp"%>
								</form>
							</div>


							<div role="tabpanel" class="tab-pane fade in ${guiaCaixa}"
								id="caixa">
								<form class="form-horizontal" method="post"
									action="sistema?page=guarda">
									<input type="hidden" name="action" value="cadastrarCaixa">
									<br>
									<p class="breadcrumb-ged">
										Dados para cadastro do(a) <b>caixa</b>
									</p>
									<%@ include file="guardaCad.jsp"%>
								</form>
							</div>


						</div>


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
