Public Class ERPLogout
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            Session.Clear()
            Response.Redirect("~\ERPLogin.aspx")
        End If
    End Sub

End Class