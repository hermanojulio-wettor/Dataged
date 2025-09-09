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

<body style="background: #fff;">
	<div id="wrapper">

		<div class="container-fluid">


			<form class="form-horizontal" method="post" id="form-relatorio"
				action="sistema?page=processo">

				<div class="col-sm-6" style="margin: 0 auto; float: none;">
					<br>
					<div class="breadcrumb-ged">
						<img src="web-files-new/img/logoDataged-5.png" width="150" /> <a
							href="logout" class="btn btn-default pull-right"><i
							class="fa fa-fw fa-power-off"></i>Sair</a>

						<p class="text-center">
							<br> <i class="fa fa-user fa-fw"></i>
							${usuarioSessao.usuario}<br>
							<b>RELATÓRIO DE TRABALHO EXTERNO</b><br>TCE - RO
						</p>
					</div>

					<div class="form-group">
						<div class="col-sm-12">
							<input type="number" name="cpf" class="form-control"
								placeholder="CPF">
						</div>

					</div>
					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								name="requerente" class="form-control"
								placeholder="NOME DO SERVIDOR">
						</div>
					</div>
					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								name="matricula" class="form-control" placeholder="MATRÍCULA">
						</div>
					</div>
					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								name="parlamentar" class="form-control"
								placeholder="PARLAMENTAR">
						</div>
					</div>
					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								name="escritorio" class="form-control"
								placeholder="ESCRITÓRIO POLÍTICO À RUA">
						</div>
					</div>
					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								name="mesAno" class="form-control"
								placeholder="MÊS ANO DE REFERÊNCIA">
						</div>
					</div>
					<div class="form-group">
						<div class="col-sm-12">
							<select class="form-control" name="municipio">
								<option value="">--</option>
								<c:forEach var="municipio" items="${listaCidadesRO}">
									<option value="${municipio.idCidade}">${municipio.nomeCidade}</option>
								</c:forEach>
							</select>
						</div>
					</div>

					<div class="form-group">
						<div class="col-sm-12 text-justify">
							<p>Declaro para os devidos fins legais que responsabilizo-me
								integralmente pela veracidade das informações prestadas no
								presente relatório, sob pena das medidas judiciais cabíveis
								(Civil e Criminal).</p>
						</div>
					</div>

					<div class="form-group">
						<div class="col-sm-12 text-justify">
							<p>1. No presente relatório deverá relacionar as atividades
								realizadas pelo servidor eos requisitos minimos de
								identificação.</p>
							<p>2. O relatório poderá ser instruído com fotos e atas de
								reuniões.</p>
							<textarea rows="5" class="form-control"></textarea>
						</div>
					</div>

					<div class="breadcrumb-ged">DOCUMENTOS E ANEXOS(FOTOS,MAPAS,
						PANFLETOS,ETC)</div>

					<div class="form-group">
						<div class="col-sm-12">
							<label class="col-md-2 control-label">Anexo:</label>
							<div class="col-md-10">
								<input name="anexo" class="input-file" type="file"
									style="margin-top: 7px;"> <small>*
									Preferencialmente em formato PDF.</small>

							</div>
						</div>
						<div class="col-sm-12 text-justify">
							<hr>
							<input type="checkbox" name="checkbox"> DECLARO SOB O
							ART. 340 DO CÓDIGO PENAL QUE AS INFORMAÇÕES PRESTADAS SÃO
							VERDADEIRAS.
						</div>
					</div>

					<hr>
					<div class="form-group">
						<div class="col-sm-12 text-justify">
							<b>ATENÇÃO! POR MOTIVO DE SEGURANÇA E PARA EVITAR FRAUDES SEU
								(IP) ESTÁ SENDO ARMAZENADO JUNTO COM O RELATÓRIO.</b>
						</div>
					</div>

					<div class="form-group">
						<div class="col-sm-12">
							<button class="btn btn-primary" type="submit">Cadastrar</button>
							&nbsp|&nbsp <span class="btn btn-primary reset">Limpar</span>
						</div>
					</div>
					<br>

				</div>

			</form>


		</div>
		<!-- /.container-fluid -->

	</div>
	<!-- /#wrapper -->


	<script type="text/javascript">
		$(".reset").click(
				function() {
					$(this).closest('form').find(
							"input[type=text], textarea, input[type=number]")
							.val("");
				});
	</script>

</body>

</html>
