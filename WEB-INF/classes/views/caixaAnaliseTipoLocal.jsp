<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<br>
<script src="web-files-new/js/jquery.min.js"></script>

<c:choose>
<c:when test="${empty setorLocalList}">
		<div class="text-center">
				<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
				Nenhum resultado encontrado para a pesquisa realizada!
		</div>
</c:when>
<c:otherwise>
<div id="localLista">
	<table class="table table-striped table-hover">
		<thead>
			<tr>
				<th>Local de Envio</th>
				<th class="col-sm-2 text-center">Qtde de processos</th>
				<th class="col-sm-1 text-center">Ação</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="dadosLocal" items="${setorLocalList}">
				<tr>
					<td>${dadosLocal.descricao}</td>
					<td class="col-sm-1 text-center">${dadosLocal.countProc}</td>
					<td class="col-sm-1 text-center">

						<button class="btn btn-default btn-xs" type="submit"
							data-placement="top" data-hover="tooltip"
							data-value="${dadosLocal.idSL}"
							data-nome="${dadosLocal.descricao}"
							title="Visualizar processos do local: ${dadosLocal.descricao}"
							id="caixaAnaliseByLocal${dadosLocal.idSL}">
							<i class="fa fa-list-alt"></i> Listar
						</button>

					</td>
				</tr>
				<script>
				$(document).ready(function() {
					$('#caixaAnaliseByLocal${dadosLocal.idSL}').click(function() {
						$varValue = $(this).data('value');
						$varNome = $(this).data('nome');
						$.ajax({
							url : 'ajax',
							data : {
								caixaAnaliseLocal : $varValue,
							},
							success : function(dados) {
								$("#localLista").hide();
								$("#listagemPorLocal").fadeIn();
								$('#descricaoLocal').html($varNome);
								$('#retornoLocal').html(dados);
							}
						});

					});
					$('#voltarListaLocal').click(function() {
						$("#listagemPorLocal").hide();
						$("#localLista").fadeIn();
					});
				});	
				</script>
			</c:forEach>
		</tbody>
	</table>
	<script type="text/javascript">
	$.ajax({
		url : 'grafico',
		data : {
			action : 'caixaAnalisePorLocal',
		},
		success : function(dados) {
			
			$('#graficoLocal').html(dados);
		}
	});
	</script>
	<!-- <div id="graficoLocal"></div> -->
</div>

</c:otherwise>
</c:choose>

<div id="listagemPorLocal" style="display: none;">
	<br> Listagem do Local: <b id="descricaoLocal"></b>
	<button class="btn btn-default btn-xs pull-right"
		id="voltarListaLocal">
		<i class="fa fa-angle-double-left "></i> Voltar listagem de Locais
	</button>
	<hr>

	<div id="retornoLocal"></div>
</div>
<br>
