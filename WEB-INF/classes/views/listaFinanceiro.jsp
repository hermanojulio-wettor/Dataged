<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<c:choose>
	<c:when test="${empty arquivoList}">
		<div class="text-center">
			<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
			Nenhum arquivo encontrado para esse processo!
		</div>
	</c:when>
	<c:otherwise>
		<form action="sistema?page=Inlite?action=excel" method="post" id="financeiroForm">
			<div>
				<div class="col-sm-2">
					<button class="btn btn-primary" type="button"
						data-toggle="modal" data-target=".updateDate">
						&nbsp;<i class="fa fa-calendar"></i>&nbsp; Postergar
					</button>
				</div>
				<div class="col-sm-2 pull-right">
					<button class="btn btn-primary" id="excelFinanceiro">
						&nbsp;<i class="fa fa-file-excel-o"></i>&nbsp; Gerar planilha excel
					</button>
				</div>
			</div>
			<script language="JavaScript">
				function toggleFinance(source) {
					checkboxes = document.getElementsByName('financeiroCheck');
					for (var i = 0, n = checkboxes.length; i < n; i++) {
						checkboxes[i].checked = source.checked;
					}
				}
			</script>
			<script>
			 $(document).on('click', '#sendUpdateDate', function() {
					$.ajax({
						url : 'sistema?page=Inlite?action=alterarData',
						type : 'post',
						data : $('form#financeiroForm').serialize(),
						success : function(data) {
							alert(data);
						}
					});
				});
			 $("#financeiroForm").submit(function(e) {

					checkboxes = document.getElementsByName('financeiroCheck');
				    var okay=false;
				    for(var i=0,l=checkboxes.length;i<l;i++)
				    {
				        if(checkboxes[i].checked)
				        {
				            okay=true;
				            break;
				        }
				    }
					if(okay){
						$(this).submit();
					} else {
						e.preventDefault();
						alert("Nenhum arquivo selecionado.");
					}
					
				});
			</script>
			<table
				class="table table-striped table-hover table-dois table-responsive">
				<thead>
					<tr>
						<th class="text-center"><input type="checkbox"
							name="allFinanceiro" onClick="toggleFinance(this)" /></th>
						<!-- <th>Arquivo</th> -->
						<th>Classe</th>
						<th>Subtipo</th>
						<th class="text-center">Valor</th>
						<th class="text-center">Data Vencimento</th>
						<th class="text-center">Codigo de Barras</th>
						<th class="text-center">Codigo</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="dados" items="${arquivoList}" varStatus="theCount">
						<c:if test="${not empty dados.dataVencimento}">
							<tr>
								<td class="text-center"><input type="checkbox"
									name="financeiroCheck" value="${dados.id}" /></td>
								<%-- <td><c:choose>
										<c:when test="${fn:length(dados.fileName) > 50}">
								${fn:substring(dados.fileName, 0, 50).concat('...')}
							</c:when>
										<c:otherwise>
								${dados.fileName}
							</c:otherwise>
									</c:choose></td> --%>
								<td>${dados.tipoFinanceiro}</td>
								<td>${dados.codSubTipoDesc}</td>
								<td class="text-center">${dados.valorFinanceiro}</td>
								<td class="text-center"><fmt:formatDate
										pattern="dd/MM/yyyy" value="${dados.dataVencimento}" /></td>
								<td class="text-center">${dados.codigoBarra}</td>
								<td class="text-center">${dados.protocolo}</td>
							</tr>
						</c:if>
					</c:forEach>
				</tbody>
			</table>
		</form>
	</c:otherwise>
</c:choose>

<div class="modal fade updateDate" tabindex="-1" role="dialog"
	aria-labelledby="myLargeModalLabel">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header">
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
				<h4 class="modal-title">
					Alterar data de vencimento
				</h4>
			</div>
			<div class="modal-body">
				<div id="corpoUpdatedDate">
					<div class="form-horizontal" id="form-email">
						<p class="breadcrumb-ged">Arquivos selecionados</p>

						<div class="form-group">
							<label class="col-sm-2 text-right">Nova data:</label>
							<div class="col-sm-4">
								<input form="financeiroForm"
									type="date" id="datepicker1"
									class="form-control input-sm" name="dataIni"
									placeholder="Início DD/MM/AAAA">
							</div>
						</div>

						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-sm-2">&nbsp;</label>
								<div class="col-sm-10" id="loadModeloEmail">
									<button class="btn btn-primary" id="sendUpdateDate">
										<i class="fa fa-envelope-o"></i> &nbsp; Atualizar
									</button>
								</div>
							</div>
							<div id="returnSendMail" class="text-center"
								style="display: none"></div>
						</div>
					</div>

				</div>
			</div>

			<div class="modal-footer" style="display: flow-root;">
				<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
			</div>
		</div>
	</div>
</div>
