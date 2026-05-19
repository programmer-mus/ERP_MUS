<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ERPLogin.aspx.vb" Inherits="ERP.ERPLogin" %>
<%@ Register assembly="DevExpress.Web.ASPxEditors.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web.ASPxEditors" tagprefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <script language="javascript" type="text/javascript">
    function test(s, e) {
        var url = window.location.href;
        var hf = document.getElementById("<%= HiddenField1.ClientID%>");
        hf.value = url;
    }

    document.onkeydown = checkKeycode
    function checkKeycode(e) {
        var keycode;
        if (window.event)
            keycode = window.event.keyCode;
        else if (e)
            keycode = e.which;
            
        // Mozilla firefox
        if ($.browser.mozilla) {
            if (keycode == 116 || (e.ctrlKey && keycode == 82)) {
                if (e.preventDefault) {
                    e.preventDefault();
                    
                    e.stopPropagation();
                }
            }
        }
        
        // IE
        else if ($.browser.msie) {
            if (keycode == 116 || (window.event.ctrlKey && keycode == 82)) {
                window.event.returnValue = false;
                window.event.keyCode = 0;
                window.status = "Refresh is disabled";
            }
        }
     
    }
    
    </script>
    
    <style type="text/css">

        .style11
        {
            width: 128px;
            height: 128px;
        }
        .style12
        {
            width: 8px;
        }
        .style13
        {
            width: 2%;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:HiddenField ID="HiddenField1" runat="server" />
    <table style="border-style: ridge; width: 42%; height: 129px; valign=middle;">
        <tr bgcolor="#9999FF" style="border-color: #6699FF">
            <td align="center" class="style12" rowspan="4" style="border-color: #6699FF">
                <img class="style11" src="Icon/Keys-icon.png" /></td>
            <td align="center" class="style10" colspan="3">
                <dx:ASPxLabel ID="ASPxLabel5" runat="server" Font-Bold="True" 
                    Font-Size="Medium" ForeColor="Black" Text="USER LOGIN" Theme="BlackGlass">
                </dx:ASPxLabel>
            </td>
        </tr>
        <tr>
            <td align="right" width="15%">
                <dx:ASPxLabel ID="ASPxLabel1" runat="server" Font-Bold="True" Font-Size="Small" 
                    ForeColor="Black" Text="Username" Theme="BlackGlass">
                </dx:ASPxLabel>
            </td>
            <td align="center">
                <dx:ASPxLabel ID="ASPxLabel3" runat="server" Font-Bold="True" Font-Size="Small" 
                    ForeColor="Black" Text=":" Theme="BlackGlass">
                </dx:ASPxLabel>
            </td>
            <td>
                <dx:ASPxTextBox ID="txtIDUser" runat="server" Theme="BlackGlass" Width="90%">
                </dx:ASPxTextBox>
            </td>
        </tr>
        <tr>
            <td align="right" width="10%">
                <dx:ASPxLabel ID="ASPxLabel2" runat="server" Font-Bold="True" Font-Size="Small" 
                    ForeColor="Black" Text="Password">
                </dx:ASPxLabel>
            </td>
            <td align="center" class="style13">
                <dx:ASPxLabel ID="ASPxLabel4" runat="server"  Font-Bold="True" Font-Size="Small" 
                    ForeColor="Black" Text=":" Theme="BlackGlass">
                </dx:ASPxLabel>
            </td>
            <td>
                <dx:ASPxTextBox ID="txtPassword" runat="server" Theme="BlackGlass" Width="90%" 
                    Password="True">
                </dx:ASPxTextBox>
            </td>
        </tr>
        <tr>
            <td align="center" class="style9" colspan="3">
                <dx:ASPxButton ID="btn_login" runat="server" Text="LOGIN" Theme="BlackGlass">
                    <ClientSideEvents Click="test" />
                </dx:ASPxButton>
            </td>
        </tr>
    </table>
</asp:Content>
