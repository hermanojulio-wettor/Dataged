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
							<i class="fa fa-hdd-o"></i> Orgão/Empresa <small>Gerenciamento de Espaço dos Arquivos </small>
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

						<form class="form-horizontal" method="post" action="" id="form-orgaoEmpresa">

							<input type="hidden" name="action" value="atualizarEspacoArquivos"> <input
								type="hidden" name="registro" value="${orgEmp.codGrupo}">

							<p class="breadcrumb-ged">Dados cadastrais</p>

														
							<div class="form-group">
								<label class="col-sm-2 control-label">Razão Social:</label>
								<div class="col-sm-5">
									<input type="text" name="razaoSocial"
										style='text-transform: uppercase'
										class="form-control input-sm" disabled="disabled" value="${orgEmp.razaoSocial}">
								</div>
								
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Nome Fantasia:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="nomeFantasia" disabled="disabled" class="form-control input-sm"
										value="${orgEmp.nomeFantasia}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">CNPJ:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										id="consultaCnpjOrgao" name="cnpj"
										class="form-control input-sm cnpjMask" disabled="disabled" value="${orgEmp.cnpj}">
								</div>
																
							</div>

							

							<p class="breadcrumb-ged">Gerenciamento de Espaço dos Arquivos</p>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Alterar Espaço Total:</label>
								<div class="col-sm-5">
									<input required name="espacoNovo" type="number" min="1" step="1" placeholder="Gigabytes(GB)" class="form-control input-sm"
										value="" />								
								</div>
																
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 text-right">Espaço Total:</label>
								<div class="col-sm-5">${espacoTotal}</div>
																	
							</div>
																
							
							
							<div class="form-group">
								<label class="col-sm-2 text-right">Espaço Usado: </label>
								<div class="col-sm-5">${espacoUsado}</div>
							</div>								
							
							<div class="form-group">
								<label class="col-sm-2 text-right">Espaço Livre: </label>
								<div class="col-sm-5">${espacoLivre}</div>
							</div> 
							
							<div class="form-group">								
								<div class="col-sm-5" id="piechart_3d" style="width: 900px; height: 500px;">${espacoLivre}</div>
							</div>
							
							
							
							
							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit">Atualizar
										</button>
								</div>
							</div>
							
														
							

							

						</form>
						
					</div>
					
				</div>

					

			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	
	
	<script src="web-files-new/js/charts-google.js"></script>
	<script type="text/javascript" language="javascript">
	google.charts.load("current", {packages:["corechart"]});
    google.charts.setOnLoadCallback(drawChart);
    function drawChart() {
  	  
  	var espUsado = ${espacoUsadoGraph};
  	var espLivre = ${espacoLivreGraph};
  	
  	var espUsadoGraph = espUsado / Math.pow(1024,3) ;
  	var espLivreGraph = espLivre / Math.pow(1024,3);
  	
  	if (espLivreGraph <= 0){
  		
  		espLivreGraph = 0;
  		
  	}
  	
      var data = google.visualization.arrayToDataTable([
        ['Task', 'Espaco em Disco'],          
        ['Usado', espUsadoGraph],
        ['Livre', espLivreGraph]          
      ]);

      var options = {
        title: 'Armazenamento Virtual(em GB)',
        is3D: true,
        slices: {
            0: { color: '#FF0000' },
            1: { color: '#D3D3D3' }
          }
      };

      var chart = new google.visualization.PieChart(document.getElementById('piechart_3d'));
      chart.draw(data, options);
    }	
	
	</script>

</body>

</html>
