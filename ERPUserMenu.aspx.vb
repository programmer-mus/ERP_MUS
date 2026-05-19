Imports System.Data.Odbc
Imports DevExpress.Web.ASPxTreeList
Imports DevExpress.Web.ASPxGridView

Public Class ERPUserMenu
    Inherits System.Web.UI.Page
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            If IsNothing(Session("spvUser")) Then
                Response.Redirect("~/ERPLogin.aspx")
            End If
        End If
    End Sub
    Private Sub xtlUserMenu_FocusedNodeChanged(sender As Object, e As System.EventArgs) Handles xtlUserMenu.FocusedNodeChanged
        '======== Get FocusedNode ========
        Dim treeList As ASPxTreeList = TryCast(sender, ASPxTreeList)
        Session("menuID") = treeList.FocusedNode.Key
        xtlUserMenu.JSProperties("cpProgGridRefresh") = True
    End Sub

    Protected Function GetRowValue(ByVal container As GridViewDataItemTemplateContainer) As String
        Dim folderStr As String = container.Grid.GetRowValuesByKeyValue(container.KeyValue, "folder_mn").ToString()
        Dim programStr As String = container.Grid.GetRowValuesByKeyValue(container.KeyValue, "Nm_Program").ToString()

        Return "'" & folderStr & "/" & programStr & ".aspx'"
    End Function
End Class