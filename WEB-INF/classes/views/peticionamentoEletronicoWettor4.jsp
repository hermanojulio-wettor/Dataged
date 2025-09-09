<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body>

	<div id="wrapper">
		

		<div id="page-wrapper2">

			<div class="container-fluid">

				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<img src="web-files-new/img/timbrado-default.png" width=300>
							<b class="pull-right">Etapa 3/3</b>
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

					<div class="col-sm-12" id="form1">

						<form class="form-horizontal" method="post" id="form-peticionamento">
							<input type="hidden" name="action" value="cadastrar5">

							<p class="breadcrumb-ged">Vamos realizar a pesquisa da sua Marcas?</p>						
							<button type="button" id="sim">Sim</button>
							<button type="submit">Não</button>

							<br>
						</form>
					</div>
					<div class="col-sm-12" id="form2" style="visibility:hidden">
					<form class="form-horizontal" method="post" id="form-peticionamento"
							enctype="multipart/form-data">
							<input type="hidden" name="action" value="cadastrar5">
							<input type="hidden" name="opts" value="true">

							<p class="breadcrumb-ged">A partir de agora precisaremos de mais informações.</p>						
							<div class="form-group">
								<label class="col-sm-2 control-label">Confirme sua marca:</label>
								<div class="col-sm-5">
									<input type="text" name="marca" class="form-control input-sm"/>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Qual seu ramo de atividade?</label>
								<div class="col-sm-5">
									<input type="text" name="atividade" class="form-control input-sm"/>
								</div>
							</div>	
							<div class="form-group">
								<label class="col-sm-2 control-label">O que sua empresa/você faz?</label>
								<div class="col-sm-5">
									<input type="text" name="faz" class="form-control input-sm"/>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Possui logomarca?</label>
								<div class="col-sm-5">
									<div class="form-group">
										<div class="col-sm-5">
											<input type="radio" id="html" name="contato" value="1" onclick="showUpload(this);">
											<label for="html">Sim</label><br> 
											<input type="radio" id="css" name="contato" value="0" onclick="showUpload(this);"> 
											<label for="css">Não</label><br>
										</div>
									</div>
								</div>
							</div>

							<div class="form-group" style="display:none" id="ulpoadField">
								<label class="col-sm-2 control-label">Selecione imagem</label> 
								<input type="file" name="logo" />
							</div>

							<br>
							
							<div class="form-group">
								<div class="col-sm-6">
									<button class="btn btn-success btn-lg" type="submit" id="enviarPeticionamento" >Próximo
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

	</div>
	<!-- /#wrapper -->
	
	<script type="text/javascript">
		document.getElementById("sim").addEventListener("click", function(){
			alert("Ficamos felizes com sua decisão.");
			document.getElementById("form2").style.visibility = "visible";
			document.getElementById("form1").style.display = "none";
		});
		function showUpload(myRadio) {
		    if (myRadio.value == "1")	{
		    	document.getElementById("ulpoadField").style.display = "inline";
		    } else {
		    	document.getElementById("ulpoadField").style.display = "none";
		    }
		}
	</script>
</body>

</html>
	