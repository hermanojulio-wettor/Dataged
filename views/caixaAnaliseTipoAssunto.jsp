<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<br>
<script src="web-files-new/js/jquery.min.js"></script>

<c:choose>
<c:when test="${empty assuntoList}">
		<div class="text-center">
				<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
				Nenhum resultado encontrado para a pesquisa realizada!
		</div>
</c:when>

<c:otherwise>

<div id="assuntoLista">
	<table class="table table-striped table-hover">
		<thead>
			<tr>
				<th>Descrição Assunto</th>
				<th class="col-sm-2 text-center">Qtde de processos</th>
				<th class="col-sm-1 text-center">Ação</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="dadosAss" items="${assuntoList}">							
				<tr>
					<td>${dadosAss.descricao}</td>
					<td class="col-sm-1 text-center">${dadosAss.countProc}</td>
					<td class="col-sm-1 text-center">

						<button class="btn btn-default btn-xs" type="submit"
							data-placement="top" data-hover="tooltip"
							data-value="${dadosAss.idAssunto}"
							data-nome="${dadosAss.descricao}"
							title="Visualizar processos do assunto: ${dadosAss.descricao}"
							id="caixaAnaliseByAssunto${dadosAss.idAssunto}">
							<i class="fa fa-list-alt"></i> Listar
						</button>

					</td>
				</tr>
				<script>
				$(document).ready(function() {
					$('#caixaAnaliseByAssunto${dadosAss.idAssunto}').click(function() {
						$varValue = $(this).data('value');
						$varNome = $(this).data('nome');
						$.ajax({
							url : 'ajax',
							data : {
								caixaAnaliseAssunto : $varValue,
							},
							success : function(dados) {
								$("#assuntoLista").hide();
								$("#listagemPorAssunto").fadeIn();
								$('#descricaoAssunto').html($varNome);
								$('#retornoAssunto').html(dados);
							}
						});						

					});
					$('#voltarListaAssunto').click(function() {
						$("#listagemPorAssunto").hide();
						$("#assuntoLista").fadeIn();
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
			action : 'caixaAnalisePorAssunto',
		},
		success : function(dados) {
			
			$('#graficoAssunto').html(dados);
		}
	});
	</script>
	<!-- <div id="graficoAssunto"></div> -->
</div>
</c:otherwise>
</c:choose>

<div id="listagemPorAssunto" style="display: none;">
	<br> Listagem do assunto: <b id="descricaoAssunto"></b>
	<button class="btn btn-default btn-xs pull-right"
		id="voltarListaAssunto">
		<i class="fa fa-angle-double-left "></i> Voltar listagem de Assuntos
	</button>
	<hr>

	<div id="retornoAssunto"></div>
</div>
<br>
