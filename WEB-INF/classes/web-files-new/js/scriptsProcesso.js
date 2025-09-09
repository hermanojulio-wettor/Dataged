$(document).on('click', '#numProList', function() {
	$varValue = $(this).data('value');
	$.ajax({
		url : 'ajax',
		data : {
			numProList : $varValue
		},
		success : function(dados) {
			$('#listaDeDocs').html(dados);
		}
	});
});
$(document).on('click', '#numProListOnline', function() {
	$varValue = $(this).data('value');
	$.ajax({
		url : 'ajax',
		data : {
			numProListOnline : $varValue
		},
		success : function(dados) {
			$('#listaDeDocs').html(dados);
		}
	});
});

$(document).on('click', '#juntadaList', function() {
	//alert('where!');
	$varValue = $(this).data('value');
	$.ajax({
		url : 'ajax',
		data : {
			juntadaList : $varValue
		},
		success : function(dados) {
			$('#listaJuntada').html(dados);
		}
	});
});


$(document).on('click', '#numProListMorto', function() {
	$varValue = $(this).data('value');
	$.ajax({
		url : 'ajax',
		data : {
			numProList : $varValue
		},
		success : function(dados) {
			$('#listaDeDocsMorto').html(dados);
		}
	});
});


$(document).on('click', '#merge', function() {
	$varValue = $(this).data('value');
	$.ajax({
		url : 'ajax',
		data : {
			merge : $varValue
		},
		success : function(dados) {
			$('#listaDeDocs').html(dados);
		}
	});
});

$(document).on('click', '#desativarDocAll', function() {
	$varValue = $(this).data('value');
	$.ajax({
		url : 'ajax',
		data : {
			merge : $varValue
		},
		success : function(dados) {
			$('#listaDeDocs').html(dados);
		}
	});
});


$(document).on('click', '#correios', function() {
	$varValue = $('#numeroCorreios').val();
	$varProc = $(this).data('value');
	
	
	alert($varValue+" - "+$varProc);
	
	$.ajax({
		url : 'ajax',
		data : {
			correios : $varValue,
			processo : $varProc
		},
		success : function(dados) {
			$('#retornoCorreios').html(dados);
		}
	});
});

$(document).on('click', '#sendMail', function() {	
	$('#returnSendMail').hide();
	$('#corpoEmail').show();
	tinyMCE.activeEditor.setContent('<body><body>');
	$varFile = $(this).data('file');
	$varValue = $(this).data('value');
	$varName = $(this).data('name');
	$varProc = $(this).data('processo');
	
	$.ajax({
		url : 'email',
		data : {
			mail : $varValue,
			arquivo : $varFile,
			nomeFile: $varName,
			processo : $varProc
		},
		success : function(dados) {
			$('#conteudoMail').html(dados);
		}
	});
});

$(document).on('click', '#enviarEmailAjax', function() {
		var new_value = $('#destinatarioEmailAjax').val();
		if (new_value == "") {
			$('#destinatarioEmailAjax').val('Insira um email');
			$('#destinatarioEmailAjax').css("border-color", "#ff5f5f");
		} else {
			$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Enviando email...</b>";
			$.ajax({
				url : 'email',
				data : {
					sendMailTo : $('#destinatarioEmailAjax').val(),
					processoMail : $('#processoEmailAjax').val(),
					fileMail : $('#arquivoEmailAjax').val(),
					textMail : tinyMCE.get('textoEmailAjax').getContent()
				},
				beforeSend : function() {
					$("#corpoEmail").hide();
					$("#returnSendMail").fadeIn();
					$("#returnSendMail").html($loading);
				},
				success : function(dados) {
					$('#corpoEmail').hide();
					$('#returnSendMail').fadeIn();
					$('#returnSendMail').html(dados);
				}
			});
		}
});

$(document).on('click', '#arqPro', function() {
	$varName = $(this).data('name');
	$varValue = $(this).data('value');
	$varFile = $(this).data('file');
	$.ajax({
		url : 'ajax',
		data : {
			arqPro : $varValue,
			nomeArq : $varFile
		},
		success : function(dados) {
			$("#listaDeDocs").hide();
			$("#cabecalhoList").hide();
			$("#visualizarDoc").fadeIn();
			$(".nomeArquivo").text($varName);
			$("#viewArq").html(dados);
		}
	});
});

$(document).on('click', '#arqProMorto', function() {
	$varName = $(this).data('name');
	$varValue = $(this).data('value');
	$varFile = $(this).data('file');
	$.ajax({
		url : 'ajax',
		data : {
			arqPro : $varValue,
			nomeArq : $varFile
		},
		success : function(dados) {
			$("#listaDeDocsMorto").hide();
			$("#cabecalhoListMorto").hide();
			$("#visualizarDocMorto").fadeIn();
			$(".nomeArquivoMorto").text($varName);
			$("#viewArqMorto").html(dados);
		}
	});
});


$(document).on('click', '#voltarListaArq', function() {
	$("#visualizarDoc").hide();
	$("#cabecalhoList").fadeIn();
	$("#listaDeDocs").fadeIn();
});

$(document).on('click', '#voltarListaArqMorto', function() {
	$("#visualizarDocMorto").hide();
	$("#cabecalhoListMorto").fadeIn();
	$("#listaDeDocsMorto").fadeIn();
});

var frm = $('#fazerUpload');
frm.submit(function(ev) {
			$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
			$.ajax({
				enctype : 'multipart/form-data',
				type : frm.attr('method'),
				url : frm.attr('action'),
				data : new FormData(this),
				processData : false,
				contentType : false,
				beforeSend : function() {
					$("#dadosUp").hide();
					$("#mensagemUpload").fadeIn();
					$("#viewReturn").html($loading);
				},
				success : function(data) {
					$("#viewReturn").html(data);
				}
			});
			ev.preventDefault();
		});
$(document).on('click', '#voltarUpload', function() {
	$("#mensagemUpload").hide();
	$("#dadosUp").fadeIn();
});

$(document).on('click','#idAssinador',function() {
	$varValue = $(this).data('value');	
	$('#assinadorIframe')
		.html("<iframe id='myIFrameSign' width='850' height='450' frameborder='0' allowfullscreen src='"+ $varValue + "'></iframe>");
});






$(document).on('click', '#openDataboxForProccess', function() {
	$varProccess = $(this).data('value');
	$.ajax({
		url : 'ajax',
		data : {
			openDataboxForProccess : $varProccess
		},
		success : function(dados) {
			$('#retornoDataboxNumero').html($varProccess);
			$('#retornoDatabox').html(dados);
		}
	});
});













