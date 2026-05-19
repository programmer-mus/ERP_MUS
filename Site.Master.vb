Public Class Site
    Inherits System.Web.UI.MasterPage
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            If IsNothing(Session("spvUser")) Then
                DxMenu.Visible = False
            Else
                DxMenu.Visible = True
            End If
        End If
    End Sub
End Class