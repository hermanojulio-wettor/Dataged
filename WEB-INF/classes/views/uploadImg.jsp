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
							<i class="fa fa-fw fa-inbox"></i> Upload <small>Uploads
								de imagens!</small>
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

						<form class="form-horizontal" method="post"
							action="sistema?page=upload&action=salvarImagen"
							enctype="multipart/form-data">

							<p class="breadcrumb-ged">Dados do destino</p>

							<div class="form-group">
								<label class="col-sm-2 text-right">CPF/CNPJ: </label>
								<div class="col-sm-5">${cpfCnpj}</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 text-right">Descrição: </label>
								<div class="col-sm-5">${descricao}</div>
							</div>

							<p class="breadcrumb-ged">Imagem para upload</p>


							<c:if test="${empty user}">
								<div class="form-group">
									<label class="col-sm-2 control-label"></label>
									<div class="col-sm-5 inputFile">
										<div class="radio">
											<!-- <label> <input type="radio" name="optionsRadios"
												value="logomarca" checked="checked"> Logomarca
											</label> &nbsp; --> <label> <input type="radio"
												name="optionsRadios" value="assinatura"> Assinatura
											</label>&nbsp; <label> <input type="radio"
												name="optionsRadios" value="timbrado"> Timbrado
											</label>
										</div>
									</div>
								</div>
							</c:if>

							<div class="form-group">
								<label class="col-sm-2 control-label"> <span
									class="glyphicon glyphicon-paperclip"></span> Imagem:
								</label>
								<div class="col-sm-6 inputFile">
									<input type="file" name="arquivo"> <br> <abbr
										title="JPG / PNG">Somente arquivos .jpg e .png</abbr>
								</div>
							</div>
							<hr>
							<div class="form-group">
								<label class="col-sm-2 control-label"></label>
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm">Fazer upload</button>
								</div>
							</div>

						</form>

						<c:if test="${not empty mensagem}">
							<hr>
							<div class='col-sm-3 text-right'>
								<b>Imagem nova cadastrada: </b>
							</div>
							<div class='col-sm-9 text-left'>${nameFile}</div>
							<div class='col-sm-3 text-right'></div>
							<div class='col-sm-9 text-left'>
								<img src="${caminho}" class="img-responsive img-thumbnail"
									width="200">
								<hr>
								<br>
							</div>

						</c:if>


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
