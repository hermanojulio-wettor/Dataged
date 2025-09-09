Dynamsoft.WebTwainEnv.RegisterEvent('OnWebTwainReady',
		Dynamsoft_OnReady);
var DWObject;
function Dynamsoft_OnReady() {
	DWObject = Dynamsoft.WebTwainEnv.GetWebTwain('dwtcontrolContainer');
	DWObject2 = Dynamsoft.WebTwainEnv
	.GetWebTwain('dwtcontrolContainerLargeViewer');
	if (DWObject) {
		DWObject.Width = 100;
		DWObject.Height = 300;
		DWObject.Resolution = 200;
		DWObject.IfShowUI = false;
		DWObject.IfDisableSourceAfterAcquire = false;
		DWObject.ShowImageEditor("dwtcontrolContainerLargeViewer", 375,
				300);
		DWObject.SetViewMode(1, 4);
	}
}
function btnUpload_onclick(registro) {
	if (window.location.protocol != "https:"){
		DWObject.HTTPPort = 80;
		DWObject.IfSSL = false; // if 80 is the port number of non-secure port
	}
	else{
		DWObject.HTTPPort = 443;
		DWObject.IfSSL = true; // if 443 is the port number of secure port
	}
	DWObject.ClearAllHTTPFormField();
	var tipoDoc = document.getElementById("selectSubtipoScan").value;
	DWObject.SetHTTPFormField("tipoDoc", tipoDoc);
	var subTipoDoc = document.getElementById("subtiposScan").value;
	DWObject.SetHTTPFormField("subTipoDoc", subTipoDoc);
	var nome = document.getElementById("nome").value;
	if (nome.endsWith(".pdf") === false){
		nome = nome + ".pdf";
	}
	var CurrentPathName = unescape(location.pathname); 
	var CurrentPath = CurrentPathName.substring(0, CurrentPathName.lastIndexOf("/") + 1);
	var strActionPage = CurrentPath + "sistema?page=upload&action=salvarArquivo&proc=" + registro;
	DWObject.HTTPUploadAllThroughPostAsPDF(
			window.location.host,
			strActionPage,
			nome
	);
}