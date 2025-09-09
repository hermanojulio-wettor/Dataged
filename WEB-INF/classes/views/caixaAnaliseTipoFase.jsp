<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<br>
<script src="web-files-new/js/jquery.min.js"></script>

<c:choose>
<c:when test="${empty faseList}">
		<div class="text-center">
				<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
				Nenhum resultado encontrado para a pesquisa realizada!
		</div>
</c:when>

<c:otherwise>
<div id="faseLista">
<table class="table table-striped table-hover">
	<thead>
		<tr>
			<th>Descrição Prazo</th>
			<th class="col-sm-2 text-center">Qtde de processos</th>
			<th class="col-sm-1 text-center">Ação</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach var="dadosFase" items="${faseList}">
			<tr>
				<td>${dadosFase.descricao}</td>
				<td class="col-sm-1 text-center">${dadosFase.countProc}</td>
				<td class="col-sm-1 text-center">

						<button class="btn btn-default btn-xs" type="submit"
							data-placement="top" data-hover="tooltip"
							data-value="${dadosFase.codFase}"
							data-nome="${dadosFase.descricao}"
							title="Visualizar processos da fase: ${dadosFase.descricao}"
							id="caixaAnaliseByFase${dadosFase.codFase}">
							<i class="fa fa-list-alt"></i> Listar
						</button>

					</td>
			</tr>
			<script>
				$(document).ready(function() {
					$('#caixaAnaliseByFase${dadosFase.codFase}').click(function() {
						$varValue = $(this).data('value');
						$varNome = $(this).data('nome');
						$.ajax({
							url : 'ajax',
							data : {
								caixaAnaliseFase : $varValue,
							},
							success : function(dados) {
								$("#faseLista").hide();
								$("#listagemPorFase").fadeIn();
								$('#descricaoFase').html($varNome);
								$('#retornoFase').html(dados);
							}
						});

					});
					$('#voltarListaFase').click(function() {
						$("#listagemPorFase").hide();
						$("#faseLista").fadeIn();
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
			action : 'caixaAnalisePorFase',
		},
		success : function(dados) {
			
			$('#graficoFase').html(dados);
		}
	});
	</script>
	<!-- <div id="graficoFase"></div> -->
</div>
</c:otherwise>
</c:choose>

<div id="listagemPorFase" style="display: none;">
	<br> Listagem de prazo: <b id="descricaoFase"></b>
	<button class="btn btn-default btn-xs pull-right"
		id="voltarListaFase">
		<i class="fa fa-angle-double-left "></i> Voltar para listagem
	</button>
	<hr>

	<div id="retornoFase"></div>
</div>

<br>