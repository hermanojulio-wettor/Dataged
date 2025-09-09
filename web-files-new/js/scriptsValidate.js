$(function() {
	$('#form-setorLocal').validate({
		errorClass : "invalid",
		rules : {
			descricao : {
				required : true
			},
			sigla : {
				required : true
			},
			/*localSuperior : {
				required : true
			},*/
			nivel : {
				required : true
			},
			/*fluxoDoc : {
				required : true
			},*/
			tamanhoDoc : {
				required : true
			}
		},
		messages : {
			descricao : "Este campo &eacute; obrigat&oacute;rio",
			sigla : "Este campo &eacute; obrigat&oacute;rio",
			/*localSuperior : "Este campo &eacute; obrigat&oacute;rio",*/
			nivel : "********",			
			tamanhoDoc : "Este campo &eacute; obrigat&oacute;rio",
		}
	});
});

$(function() {
	$('#form-orgaoEmpresa').validate({
		errorClass : "invalid",
		rules : {
			razaoSocial : {
				required : true
			},
			nomeFantasia : {
				required : true
			},
			cnpj : {
				required : true
			},
			email : {
				required : true,
				email : true
			},
			telefone : {
				required : true
			},
			endereco : {
				required : true
			},
			numero : {
				required : true
			},
			bairro : {
				required : true
			},
			cep : {
				required : true
			},
			estado : {
				required : true
			},
			cidade : {
				required : true
			}
		},
		messages : {
			razaoSocial : "Este campo &eacute; obrigat&oacute;rio",
			nomeFantasia : "Este campo &eacute; obrigat&oacute;rio",
			cnpj : "Este campo &eacute; obrigat&oacute;rio",
			telefone : "Este campo &eacute; obrigat&oacute;rio",
			endereco : "Este campo &eacute; obrigat&oacute;rio",
			numero : "*********",
			bairro : "Este campo &eacute; obrigat&oacute;rio",
			cep : "Este campo &eacute; obrigat&oacute;rio",
			estado : "Este campo &eacute; obrigat&oacute;rio",
			cidade : "Este campo &eacute; obrigat&oacute;rio",
			email : "Preencha seu e-mail v&aacute;lido",
		}
	});
});

$(function() {
	$('#form-usuario')
			.validate(
					{
						errorClass : "invalid",
						rules : {
							usuario : {
								required : true
							},
							cpfCnpj : {
								required : true
							},
							email : {
								required : true,
								email : true
							},
							sms : {
								required : true
							},
							senha : {
								required : true
							},
							confirmeSenha : {
								required : true,
								equalTo : "#senha"
							},
							local : {
								required : true
							},
							nivel : {
								required : true
							},
							orgao : {
								required : true
							}
						},
						messages : {
							usuario : "Este campo &eacute; obrigat&oacute;rio",
							cpfCnpj : "Este campo &eacute; obrigat&oacute;rio",
							email : "Este campo &eacute; obrigat&oacute;rio",
							sms : "Este campo &eacute; obrigat&oacute;rio",
							senha : "Este campo &eacute; obrigat&oacute;rio",
							confirmeSenha : {
								required : "Este campo &eacute; obrigat&oacute;rio",
								equalTo : "O campo confirme senha deve ser igual ao campo senha."
							},
							local : "Este campo &eacute; obrigat&oacute;rio",
							nivel : "Este campo &eacute; obrigat&oacute;rio",
							orgao : "Este campo &eacute; obrigat&oacute;rio",
						}
					});
});

$(function() {
	$('#form-tipo').validate({
		errorClass : "invalid",
		rules : {
			descricaoTipo : {
				required : true
			}
		},
		messages : {
			descricaoTipo : "Este campo &eacute; obrigat&oacute;rio"
		}
	});
});

$(function() {
	$('#form-subTipo').validate({
		errorClass : "invalid",
		rules : {
			listTipo : {
				required : true
			},
			descricaoSubTipo : {
				required : true
			}
		},
		messages : {
			listTipo : "Este campo &eacute; obrigat&oacute;rio",
			descricaoSubTipo : "Este campo &eacute; obrigat&oacute;rio"
		}
	});
});

$(function() {
	$('#form-assunto').validate({
		errorClass : "invalid",
		rules : {
			descricao : {
				required : true
			}
		},
		messages : {
			descricao : "Este campo &eacute; obrigat&oacute;rio"
		}
	});
});

$(function() {
	$('#form-cliente').validate({
		errorClass : "invalid",
		rules : {
			cpfCnpj : {
				required : true
			},
			/*rgInscricao : {
				required : true
			},*/
			nome : {
				required : true
			},
			razaoSocial : {
				required : true
			},
			nomeFantasia : {
				required : true
			},
			/*enderecoC : {
				required : true
			},
			numeroC : {
				required : true
			},
			bairroC : {
				required : true
			},
			cepC : {
				required : true
			},*/
			estadoC : {
				required : true
			},
			cidadeC : {
				required : true
			},
			/*telefoneR : {
				required : true
			},*/
		},
		messages : {
			cpfCnpj : "Este campo &eacute; obrigat&oacute;rio",
			/*rgInscricao : "Este campo &eacute; obrigat&oacute;rio",*/
			nome : "Este campo &eacute; obrigat&oacute;rio",
			razaoSocial : "Este campo &eacute; obrigat&oacute;rio",
			nomeFantasia : "Este campo &eacute; obrigat&oacute;rio",
			/*enderecoC : "Este campo &eacute; obrigat&oacute;rio",
			numeroC : "*********",
			bairroC : "Este campo &eacute; obrigat&oacute;rio",
			cepC : "Este campo &eacute; obrigat&oacute;rio",*/
			estadoC : "Este campo &eacute; obrigat&oacute;rio",
			cidadeC : "Este campo &eacute; obrigat&oacute;rio",
			/*telefoneR : "Este campo &eacute; obrigat&oacute;rio",*/
		}
	});
});

$(function() {
	$('#form-processo').validate({
		errorClass : "invalid",
		rules : {
			assunto : {
				required : true
			},
			numeroPro : {
				required : true
			},
			locDes : {
				required : true
			},
			dataIni : {
				required : true
			},
			cpfCnpj : {
				required : true
			}
		/*
		 * galpaoGuarda : { required : true }, ruaGuarda : { required : true },
		 * blocoGuarda : { required : true }, andarGuarda : { required : true },
		 * paleteGuarda : { required : true }, caixaGuarda : { required : true },
		 * statusGuarda : { required : true },
		 */
		},
		messages : {
			assunto : "Este campo &eacute; obrigat&oacute;rio",
			numeroPro : "Este campo &eacute; obrigat&oacute;rio",
			locDes : "Este campo &eacute; obrigat&oacute;rio",
			dataIni : "Este campo &eacute; obrigat&oacute;rio",
			cpfCnpj : "Este campo &eacute; obrigat&oacute;rio"
		/*
		 * galpaoGuarda : "Este campo &eacute; obrigat&oacute;rio", ruaGuarda :
		 * "Este campo &eacute; obrigat&oacute;rio", blocoGuarda : "Este campo
		 * &eacute; obrigat&oacute;rio", andarGuarda : "Este campo &eacute;
		 * obrigat&oacute;rio", paleteGuarda : "Este campo &eacute;
		 * obrigat&oacute;rio", caixaGuarda : "Este campo &eacute;
		 * obrigat&oacute;rio", statusGuarda : "Este campo &eacute;
		 * obrigat&oacute;rio"
		 */
		}
	});
});

$(function() {
	$('#form-peticionamento').validate({
		errorClass : "invalid",
		rules : {
			assunto : {
				required : true
			},
			numeroPro : {
				required : true
			},
			locDes : {
				required : true
			},
			dataIni : {
				required : true
			},			
			cpfCnpj : {
				required : true
			},
			email : {
				required : true
			}
		/*
		 * galpaoGuarda : { required : true }, ruaGuarda : { required : true },
		 * blocoGuarda : { required : true }, andarGuarda : { required : true },
		 * paleteGuarda : { required : true }, caixaGuarda : { required : true },
		 * statusGuarda : { required : true },
		 */
		},
		messages : {
			assunto : "Este campo &eacute; obrigat&oacute;rio",
			numeroPro : "Este campo &eacute; obrigat&oacute;rio",
			locDes : "Este campo &eacute; obrigat&oacute;rio",
			dataIni : "Este campo &eacute; obrigat&oacute;rio",
			cpfCnpj : "Este campo &eacute; obrigat&oacute;rio",
			email : "Este campo &eacute; obrigat&oacute;rio"
		/*
		 * galpaoGuarda : "Este campo &eacute; obrigat&oacute;rio", ruaGuarda :
		 * "Este campo &eacute; obrigat&oacute;rio", blocoGuarda : "Este campo
		 * &eacute; obrigat&oacute;rio", andarGuarda : "Este campo &eacute;
		 * obrigat&oacute;rio", paleteGuarda : "Este campo &eacute;
		 * obrigat&oacute;rio", caixaGuarda : "Este campo &eacute;
		 * obrigat&oacute;rio", statusGuarda : "Este campo &eacute;
		 * obrigat&oacute;rio"
		 */
		}
	});
});

$(function() {
	$('#form-modelo').validate({
		errorClass : "invalid",
		rules : {
			descricao : {
				required : true
			},
			setorLocal : {
				required : true
			}
		},
		messages : {
			descricao : "Este campo &eacute; obrigat&oacute;rio",
			setorLocal : "Este campo &eacute; obrigat&oacute;rio"
		}
	});
});

$(function() {
	$('#form-arquivoFisico')
			.validate(
					{
						errorClass : "invalid",
						rules : {
							caixa : {
								required : true
							},
							documento : {
								required : true
							},
							volume : {
								required : true
							},
							conferente : {
								required : true
							},
							quantidade : {
								required : true,
								number : true
							},
							ultima : {
								required : true
							}
						},
						messages : {
							caixa : "Este campo &eacute; obrigat&oacute;rio",
							documento : "Este campo &eacute; obrigat&oacute;rio",
							volume : "Este campo &eacute; obrigat&oacute;rio",
							conferente : "Este campo &eacute; obrigat&oacute;rio",
							quantidade : "Este campo &eacute; obrigat&oacute;rio e do tipo num&eacute;rico",
							ultima : "Este campo &eacute; obrigat&oacute;rio",
						}
					});
});

$(function() {
	$('#form-despacharProc').validate({		
		errorClass : "invalid",
		rules : {
			locDes : {				
				required : true				
			}
		},		
		messages : {
			locDes : "Este campo &eacute; obrigat&oacute;rio"
		}		
	});
});

$(function() {
	$('#form-fase').validate({
		errorClass : "invalid",
		rules : {
			descricao : {
				required : true
			},
			qtdeDiasVenc : {
				required : true
			},
			qtdeDiasAviso : {
				required : true
			}
		},
		messages : {
			descricao : "Este campo &eacute; obrigat&oacute;rio",
			qtdeDiasVenc : "*****",
			qtdeDiasAviso : "*****"
		}
	});
});

$(function() {
	$('#form-relatorio').validate({
		errorClass : "invalid",
		rules : {
			cpf : {
				required : true
			},
			requerente : {
				required : true
			},
			matricula : {
				required : true
			},
			parlamentar : {
				required : true
			},
			escritorio : {
				required : true
			},
			mesAno : {
				required : true
			},
			municipio : {
				required : true
			},
			checkbox : {
				required : true
			}
		},
		messages : {
			cpf : "Este campo &eacute; obrigat&oacute;rio",
			requerente : "Este campo &eacute; obrigat&oacute;rio",
			matricula : "Este campo &eacute; obrigat&oacute;rio",
			parlamentar : "Este campo &eacute; obrigat&oacute;rio",
			escritorio : "Este campo &eacute; obrigat&oacute;rio",
			mesAno : "Este campo &eacute; obrigat&oacute;rio",
			municipio : "Este campo &eacute; obrigat&oacute;rio",
			checkbox : "***"
		}
	});
});

$(function() {
    $('#form-processo-juris').validate({
        errorClass : "invalid",
        rules : {
            cpfCnpj: {
                required : true
            },
            marca : {
                required : true
            },
            tipoDoc : {
                required : true
            },
            arquivo: {
                required : true
            }
            
        },
        messages : {
            cpfCnpj : "Este campo &eacute; obrigat&oacute;rio",
            marca : "Este campo &eacute; obrigat&oacute;rio",
            tipoDoc : "Este campo &eacute; obrigat&oacute;rio",
            arquivo : "Este campo &eacute; obrigat&oacute;rio"
        }
    });
});