<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
<script src="<c:url value="//ckeditor/ckeditor.js" />"></script>
</head>

<body>
	<div id="wrapper">

		<%@ include file="//includes/navbar.jsp"%>

		<div id="page-wrapper">

			<div class="container-fluid">


				<div class="row">
					<div class="col-sm-12">

						<div id="formCadReq">
							<form class="form-horizontal" method="post"
								id="atualizarConteudo"
								action="sistema?page=processo&action=atualizarConteudo">
								<input type="hidden" name="registro" value="${dadosArq.id}">
								<input type="hidden" name="nomeDoc" value="${dadosArq.fileName}">
								<input type="hidden" name="processo" value="${dadosArq.numPro}">
								<input type="hidden" name="jsid" value="${jsid}">
								<input type="hidden" name="topdf" id="topdf" value=0>
								<input type="hidden" id="docxEditorOutput" name="editorOutput" value="something" />
								
								<p class="breadcrumb-ged">Conteúdo</p>

								<textarea name="editorDocx" id="editorDocx" rows="10" cols="80">${docxContent}</textarea>
								<hr>
								<div class="form-group">
									<div class="col-sm-8">
										<button class="btn btn-primary" id="updContent" onclick="javascript:mySave(0)">Atualizar
											documento</button>&nbsp;&nbsp;
										<button class="btn btn-primary" id="updContentpdf" onclick="javascript:mySave(1)">
										Salvar como PDF</button>
									</div>
								</div>
								<div id="mensagemUpload" style="display: none;"
									class="text-center">
									<div id="viewReturn"></div>
									<br>
									<button class="btn btn-default btn-xs" id="voltarEdit"
									onClick="history.back()">
										<i class="fa fa-angle-double-left "></i> Voltar para processo
									</button>
									<br> <br>
								</div>

							</form>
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
	<script>
			CKEDITOR.replace('editorDocx', {
			language : 'pt',
			extraAllowedContent : 'img',
			fullPage : false,
			extraPlugins : 'stylesheetparser',
			height : 500,
			toolbar :
				[
					['SelectAll','Cut','Copy','Paste','PasteText','PasteFromWord','RemoveFormat'],
				    ['Undo','Redo'],['Find','Replace'],['Maximize'],
			   		['Font','FontSize'],['Bold','Italic','Underline','Strike','-','Subscript','Superscript', '-', 'TextColor'], // 'BGColor'
			   		['Link','Unlink','Anchor'],
			   		['Styles'],
				    ['Outdent','Indent'],['JustifyLeft','JustifyCenter','JustifyRight','JustifyBlock'],
				    ['NumberedList','BulletedList'],
				    //['Image'],
				    ['Table']
					]
			});
			
		
		function mySave(pdf) {
			document.getElementById("updContent").style.visibility = "hidden";
			document.getElementById("updContentpdf").style.visibility = "hidden";
			document.getElementById("topdf").value = pdf;

			var contents = CKEDITOR.instances.editorDocx.getData();
			contents = contents.replace(
					/(\&lt;img[^\>]+)(src="data[^"]+")([^\>]*&gt;)/g, "$1$3");
			// Remove image data uri
			// from 'src="data:' to next '"'
			document.getElementById("docxEditorOutput").value = contents;
			//alert(contents);
			$("#atualizarConteudo").submit(function(e) {

				e.preventDefault(); // avoid to execute the actual submit of the form.

				var form = $(this);
				var url = form.attr('action');

				$.ajax({
					type : "POST",
					url : url,
					data : form.serialize(),
					success : function(data, textStatus, jqXHR) {
						window.history.back();
					},
					error: function(XMLHttpRequest, textStatus, jqXHR) { 
				        alert(XMLHttpRequest.responseText); 
				        document.getElementById("updContent").style.visibility = "visible";
						document.getElementById("updContentpdf").style.visibility = "visible";
				    }   
				});
			});
		}
	</script>
</body>

</html>