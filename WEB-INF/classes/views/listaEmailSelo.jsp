<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="modal-header">
    <button type="button" class="close" data-dismiss="modal"
            aria-label="Close">
        <span aria-hidden="true">&times;</span>
    </button>
    <h4 class="modal-title">
        Emails enviados
    </h4>
</div>
<div class="modal-body">
    <div class="form-horizontal" id="form-email">
        <div class="col-sm-12">
			<div class="form-group">
                <div class="col-sm-11">
                    <div id="ajaxEmailSelo"></div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal-footer" style="display: flow-root;">
    <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
</div>