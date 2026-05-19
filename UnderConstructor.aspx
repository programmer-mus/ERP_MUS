<%@ Page Title="Under Constructor" Language="vb" MasterPageFile="~/Site.Master" AutoEventWireup="false" CodeBehind="UnderConstructor.aspx.vb" Inherits="ERP.UnderConstructor" %>

<%@ Register Assembly="DevExpress.Web.ASPxEditors.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web.ASPxEditors" TagPrefix="dx" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <script type="text/javascript">
    document.onkeydown = function () {
        //alert('keycode='+event.keyCode + 'event.ctrlKey='+event.ctrlKey ); 
        switch (event.keyCode) {
            case 116: //F5 
                event.returnValue = false;
                event.keyCode = 0;
                window.status = 'Refresh is disabled';
                return false;
            case 78: //n 
                if (event.ctrlKey) {
                    event.returnValue = false;
                    event.keyCode = 0;
                    window.status = 'New window is disabled';
                    return false;
                }
            case 82: //r 
                if (event.ctrlKey) {
                    event.returnValue = false;
                    event.keyCode = 0;
                    window.status = 'Refresh is disabled';
                    return false;
                }
        }
    }
</script>

<script src="Scripts/jquery-1.4.1.min.js" type="text/javascript"></script>
    <link href="Styles/bootstrap-responsive.min.css" rel="stylesheet" type="text/css"/>
    <link href="Styles/bootstrap.min.css" rel="Stylesheet" type="text/css"/>
    <link href="Styles/font-awesome.min.css" rel="stylesheet" type="text/css" />

    <script type="text/javascript" src="Scripts/jquery-1.4.1.min.js"></script>
    <script type="text/javascript" src="Scripts/bootstrap.min.js"></script>
    <style type="text/css">
    
    .redborder {
    border:2px solid #f96145;
    border-radius:2px;
}

.hidden {
    display: none;
}

.visible {
    display: normal;
}

.colored {
    background-color: #FFFFFF;
}

.row {
    padding: 20px 0px;
}

.bigicon {
    font-size: 97px;
    color: #f96145;
}

.contcustom {
    text-align: center;
    width: 300px;
    border-radius: 0.5rem;
    top: 0;
    bottom: 0;
    left: 0;
    right: 0;
    margin: 10px auto;
    background-color: white;
    padding: 20px;
}

input {
    width: 100%;
    margin-bottom: 17px;
    padding: 15px;
    background-color: #ECF4F4;
    border-radius: 2px;
    border: none;
}

h2 {
    margin-bottom: 20px;
    font-weight: bold;
    color: #ABABAB;
}

.btn {
    border-radius: 2px;
    padding: 10px;
}

.med {
    font-size: 27px;
    color: white;
}

.medhidden {
    font-size: 27px;
    color: #f96145;
    padding: 10px;
    width:100%;
}

.wide {
    background-color: #8EB7E4;
    width: 100%;
    -webkit-border-top-right-radius: 0;
    -webkit-border-bottom-right-radius: 0;
    -moz-border-radius-topright: 0;
    -moz-border-radius-bottomright: 0;
    border-top-right-radius: 0;
    border-bottom-right-radius: 0;
}
</style>

</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="container">

<!-- Interactive Login - START -->
<div class="container">
    <div class="row colored">
        <div id="contentdiv" class="contcustom">
            <h2>Login</h2>
            <div>
                <input id="username" type="text" placeholder="username" onkeypress="check_values();">
                <input id="password" type="password" placeholder="password" onkeypress="check_values();">
                <button id="button1" class="btn btn-default wide hidden"><span class="fa fa-check med"></span></button>
            </div>
        </div>
    </div>
</div>
</asp:Content>
