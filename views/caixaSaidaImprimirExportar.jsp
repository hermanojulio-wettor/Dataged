<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>


<script>
	$(document).ready(function() {
		$("#btnExport").click(function() {
			$("#tblExport").table2excel({
				exclude : ".dropdown-menu",
				name : "caixa saida",
				filename : "report.xls",
				preserveColors : false
			});
		});
	});
</script>

<script type="text/javascript">
	function PrintElem() {
		var mywindow = window.open('', 'PRINT', '');

		mywindow.document.write('<html><head><title>' + document.title
				+ '</title>');

		mywindow.document
				.write('<link href="web-files-new/bootstrap/css/bootstrap.css" rel="stylesheet">');

		mywindow.document.write('</head><body >');
		mywindow.document.write(document.getElementById("content").innerHTML);
		mywindow.document.write('</body></html>');

		mywindow.document.close(); // necessary for IE >= 10
		mywindow.focus(); // necessary for IE >= 10*/

		mywindow.print();
		mywindow.close();

		return true;
	}

	function printDiv(divName) {
		var printContents = document.getElementById(divName).innerHTML;
		var originalContents = document.body.innerHTML;

		document.body.innerHTML = printContents;

		window.print();

		document.body.innerHTML = originalContents;
	}
</script>
</head>

<body style="background-color: #fff">



	<div class="container">


		<div class="row">
			<div class="col-lg-12">
				<h3 class="page-header">
					<i class="fa fa-fw fa-file-o">&nbsp;&nbsp;</i>Relátorio de documentos<small>&nbsp;&nbsp;
						Exportar/Imprimir</small> <a href="#"
						class="btn btn-default btn-xs pull-right" id="btnExport"
						style="margin-left: 10px;">Exportar pra XLS</a> <a href="#"
						class="btn btn-default btn-xs pull-right"
						onclick="printDiv('content')"> Imprimir </a>
				</h3>
			</div>
		</div>


		<div class="row">

			<div class="col-sm-12" id="content">

				<p class="breadcrumb-ged">
					Documentos encontrados: <b>${ dadosList.size()}</b>
				</p>




				<c:choose>
					<c:when test="${empty dadosList}">
						<div class="text-center">
							<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
							Nenhum item na sua caixa de saída!
						</div>
					</c:when>
					<c:otherwise>


						<table class="table table-striped" id="tblExport">
							<thead>
								<tr>
									<th>Documento</th>
									<th>Requerente</th>
									<th>Tipo</th>
									<th class="col-sm-1 text-center">StatusPro</th>
									<th class="col-sm-1 text-center">Data Início</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach items="${dadosList}" var="dados" varStatus="i">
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

					</c:otherwise>
				</c:choose>
				<br>


			</div>


		</div>


	</div>


</body>

</html>
