<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>





<div class="modal-header">
	<!-- <button type="button" class="close" data-dismiss="modal" aria-label="Close">
		<span aria-hidden="true">&times;</span>
	</button> -->
	<h4 class="modal-title" id="myModalLabel">Certidão
	
	<button id="cmd" class="btn btn-danger pull-right">Imprimir PDF</button>	
	</h4>
</div>
<div class="modal-body">
	<script type="text/javascript">
		function PrintElem() {
			var mywindow = window.open('', 'PRINT', 'height=400,width=600');

			mywindow.document.write('<html><head><title>' + document.title
					+ '</title>');
			mywindow.document.write('</head><body >');
			mywindow.document.write(document.getElementById("content").innerHTML);
			mywindow.document.write('</body></html>');

			mywindow.document.close(); // necessary for IE >= 10
			mywindow.focus(); // necessary for IE >= 10*/

			mywindow.print();
			/* mywindow.close(); */

			return true;
		}
	</script>
	
	
	<script type="text/javascript">
	 $(document).ready(function() {
			$(document).on('click', '#cmd', function() {
				var result = $('<div></div>').append($('#content').clone()).html();
				$.ajax({
					type: "POST",
					url : 'ajax',
					data : {
						gerarCertidao : result,
						certidaoHash : "${certidaoHash}"
					},
					success : function(dados) {
						//$('#retornoPrintAndPdf').html(dados);
						/* alert(dados); */
						PrintElem();
					}
				});
			});
		});
	</script>

	<div id="retornoPrintAndPdf"> 




		<div id="content">

			<p style="text-align: center;">
				<strong>CERTIDÃO DA JUSTIÇA DESPORTIVA - CERJUDES</strong>
			</p>
			<p style="text-align: center;">
				<strong>ANTECEDENTES DESPORTIVOS</strong>
			</p>
			<p style="text-align: center;">
				<strong>${origem}</strong>
			</p>
			<p>&nbsp;</p>
			<p>
				CERTIDÃO Nº: <strong>${certidaoHash}</strong>
			</p>
			<p>&nbsp;</p>
			<p style="font-size: 12px;">
				CERTIFICO que, revendo os registros de condenações, até a presente data,
				contra <strong>${certidaoList[0].descNome}</strong>, CBF/OUTROS n&ordm; <strong>${certidaoList[0].cbf}</strong>, <strong>CONSTA</strong> no(s) 
				<strong>
					${origem}
				</strong> 
				o(s) seguinte(s) processo(s) e condenação(ões):
			</p>
			<p>&nbsp;</p>
			<table class="table table-striped table-hover" border="1">
				<tbody>
					<tr>
						<th>
							<p>NOME</p>
						</th>
						<th>
							<p>CBF/OUTROS</p>
						</th>
						<th>
							<p>PROCESSO</p>
						</th>
						<th>
							<p>ORIGEM</p>
						</th>
						<th>
							<p>DATA</p>
						</th>
						<th>
							<p>ARTIGO(S)</p>
						</th>
						<th>
							<p>PENA</p>
						</th>
					</tr>
					<c:forEach var="dados" items="${certidaoList}">
						<tr>
							<td>
								<p>${dados.descNome}</p>
							</td>
							<td>
								<p>${dados.cbf}</p>
							</td>
							<td>
								<p>${dados.processo}</p>
							</td>
							<td>
								<p>${dados.origem}</p>
							</td>
							<td>
								<p>
								<fmt:formatDate value="${dados.data}" pattern="dd/MM/yyyy"/>
								</p>
							</td>
							<td>
								<p>${dados.artigo}</p>
							</td>
							<td>
								<p>${dados.pena}</p>
							</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
			<p>&nbsp;</p>
			<!-- <p style="font-size: 12px;">
				Art. 49 do RGC - É responsabilidade única e exclusiva de cada clube disputante da competição o controle e cumprimento de penalidades decorrentes da aplicação de cartões amarelos e/ou vermelhos, bem como de sanções aplicadas pela Justiça Desportiva e CNRD.
			</p> -->
			<p>&nbsp;</p>
			<p>CERTIFICO, finalmente, que esta certidão só é válida por 30
				(trinta) dias, a contar da data de sua emissão.</p>
			<p>
				O referido é verdade e dou fé <strong>${origemAbaixo}</strong>, <strong>${dataHora}</strong>
			</p>
			<p>&nbsp;</p>
			<p>OBSERVAÇÕES:</p>
			<p>a) os dados informados são de responsabilidade do solicitante e devem ser conferidos pelo interessado e/ou destinatário;</p>
			<p>
				b) a autenticidade deste documento poderá ser confirmada através do <strong>QRCODE</strong>;
			</p>
			<p>
				c) a presente certidão é válida para: <strong>${origemAbaixo}</strong>.
			</p>
			
			<hr>
			
			<div>
				<div style="float: left; margin-right: 10px; margin-top: -5px; width: 50px; height: 100px;">
					<img src="web-files-new/img/qr-code-dataged.png" style="margin-top: 8px;" width="50"/>
				</div>
				
				<div style="float: inherit; margin: 20px 10px; text-align: justify;">
					Documento assinado eletronicamente por ${usuarioSessao.usuario} na forma do artigo 1º, inciso III da lei 11.419, de 19 de dezembro de 2006. 
					A conferência da autenticidade do documento estará disponível no endereço eletrônico http://174.142.205.65:8080/dataged/validar-certidao
					mediante o preenchimento do código verificador ${certidaoHash} na Data e Hora: ${dataHora}
				</div>			
			</div>

		</div>



	</div>
</div>
<!-- <div class="modal-footer">
	<button id="cmd" class="btn btn-danger pull-left" onclick="PrintElem()">Imprimir PDF</button>
	<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
</div> -->







