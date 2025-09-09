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

			mywindow.document.write('<html><head><title>' + document.title + '</title>');
			mywindow.document.write('</head><body >');
			mywindow.document.write(document.getElementById("content").innerHTML);
			mywindow.document.write('</body></html>');

			/* mywindow.document.close(); */ // necessary for IE >= 10
			/* mywindow.focus() */; // necessary for IE >= 10*/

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
						certidaoHash : "${certidaoHash}",
						certidaoNome : "${nome}"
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
				<strong>${descricao}</strong>
			</p>
			<p style="text-align: center; text-transform: uppercase;">
				<strong>${tribunal}</strong>
			</p>
			<p>&nbsp;</p>
			<p>
				CERTIDÃO Nº: <strong>${certidaoHash}</strong>
			</p>
			<p>&nbsp;</p>

			<p style="font-size: 12px;">
				CERTIFICO que, revendo os registros de condenações, até a presente data, contra 
				<strong>${nome}</strong>, CBF/OUTROS n&ordm; <strong>${cbf}</strong>, <strong>NADA CONSTA no</strong> 
				<strong>${descricao}</strong>.
			</p>

			<p>&nbsp;</p>
			<p>CERTIFICO, finalmente, que esta certidão só é válida por 30
				(trinta) dias, a contar da data de sua emissão.</p>
			<p>
				O referido é verdade e dou fé <strong>${origem}</strong>, <strong>${dataHora}</strong>
			</p>
			<p>&nbsp;</p>
			<p>OBSERVAÇÕES:</p>
			<p>a) os dados informados são de responsabilidade do solicitante e devem ser conferidos pelo interessado e/ou destinatário;</p>
			<p>
				b) a autenticidade deste documento poderá ser confirmada através do <strong>QRCODE</strong>;
			</p>
			<p>
				c) a presente certidão é válida para: <strong>${origem}</strong>.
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

<!-- <div class="modal-footer text-center">
	<button id="cmd" class="btn btn-danger" onclick="PrintElem()">Imprimir PDF</button>
	<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
</div>


 -->




