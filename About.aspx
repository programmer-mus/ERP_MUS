<%@ Page Title="About Us" Language="vb" MasterPageFile="~/Site.Master" AutoEventWireup="false"
    CodeBehind="About.aspx.vb" Inherits="ERP.About" %>

<%@ Register Assembly="DevExpress.Web.ASPxEditors.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web.ASPxEditors" TagPrefix="dx" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    
    <div class="container">
        <div class="container-fluid">
            <div class="row-fluid"style="margin-top: 6%">
                <table>
                    <tr>
                        <td>
                            <div class="span8">
                                <img src="Styles/Images/Login.jpg" />
                            </div>
                        </td>
                    </tr>
                </table>
                
                <div class="span3">
                    
                    <div class="alert alert-error">
                        <button type="button" class="close" data-dismiss="alert">×</button>
                    </div>
                    <div class="control-group">
                    </div>
                    <div class="control-group">
                    </div>
                    <div>
                        <button class="btn btn-large btn-primary" type="submit">Sign in</button>
                    </div>
                </div>
            </div>
        </div>
    </div>



    <%--<h2>
        About
    </h2>
    <p>
        Put content here.
    </p>--%>
</asp:Content>
