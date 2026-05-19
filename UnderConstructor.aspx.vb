Imports System.Diagnostics

Public Class UnderConstructor
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            '    'If IsNothing(Session("spvUser")) Then
            '    '    Response.Redirect("~/ERPLogin.aspx")
            '    'End If
        End If
    End Sub

End Class