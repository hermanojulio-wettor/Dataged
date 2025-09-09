<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<c:choose>
	<c:when test="${empty arquivoList}">
		<div class="text-center">
			<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
			Nenhum arquivo PDF encontrado para esse processo!
		</div>
	</c:when>
	<c:otherwise>

		<div id="dadosUp">

			<script language="JavaScript">
				function toggle(source) {
					checkboxes = document.getElementsByName('mergeCheck');
					for (var i = 0, n = checkboxes.length; i < n; i++) {
						checkboxes[i].checked = source.checked;
					}
				}
			</script>

			<form class="form-horizontal" method="post"
				action="sistema?page=merge">

				<div class="col-sm-8">

					<table class="table table-striped table-hover table-dois">
						<thead>
							<tr>
								<th class="text-center"><input type="checkbox" name="all"
									onClick="toggle(this)" /></th>
								<th>Arquivo</th>
								<th class="text-center">Versão</th>
								<th class="text-center">Tamanho</th>
								<th class="text-center">Páginas</th>
								<th class="text-center">Data</th>
							</tr>
						</thead>
						<tbody>

							<c:forEach var="dados" items="${arquivoList}">
							<input type="hidden" name="numPro" value="${numPro}" />
								<tr>
									<td class="text-center"><input type="checkbox"
										name="mergeCheck" value="${dados.hash}" /></td>
									<td>${dados.fileName}</td>
									<td class="text-center">${dados.versao}</td>
									<td class="text-center">${dados.fileSizeMb}</td>
									<td class="text-center">${dados.paginas}</td>
									<td class="text-center">${dados.dataText}</td>
								</tr>
							</c:forEach>

						</tbody>
					</table>
				</div>
				<div class="col-sm-4 text-center">

					<h4>Selecione quais arquivos deseja mesclar.</h4>
					<hr>
					<div class="col-lg-12 col-md-12 text-center">
						<button class="btn btn-primary" type="submit">
							&nbsp;<i class="fa fa-file-pdf-o"></i>&nbsp; Mesclar PDF
						</button>
					</div>

				</div>
			</form>
		</div>
	</c:otherwise>
</c:choose>