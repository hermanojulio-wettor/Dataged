let confirmar = {
    deletar: function (id, nome) {
        if (confirm("Deseja realmente excluir o anexo " + nome + "?")) {
            window.location = "sistema?page=GerarAnexoCon&action=excluir&registro=" + id;
        }
    },
    mudarStatus: function (id,nome) {
        if (confirm("Deseja realmente mudar o status do anexo " + nome + "?")) {
            window.location = "sistema?page=GerarAnexoCon&action=mudarStatus&registro=" + id;
        }
    }
}