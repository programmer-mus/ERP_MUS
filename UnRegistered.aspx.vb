Imports Microsoft.VisualBasic
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Web.Configuration
Imports DevExpress.Web.ASPxGridView
Imports DevExpress.Web.ASPxEditors
Imports DevExpress.Web.ASPxRoundPanel


Public Class UnRegistered
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        'If Not Page.IsPostBack Then
        '    If IsNothing(Session("spvUser")) Then
        '        Response.Redirect("~/ERPLogin.aspx")
        '    End If
        'End If
    End Sub

    Protected Sub searchBtn_Click(ByVal sender As Object, ByVal e As EventArgs) Handles searchBtn.Click
        Dim searchString As String = searchTxt.Text
        If searchString = "" Then
            ASPxGridView1.FilterExpression = ""
        Else
            Dim fExpr As String = ""
            For Each column As GridViewColumn In ASPxGridView1.Columns
                If TypeOf column Is GridViewDataColumn Then
                    If fExpr = "" Then
                        fExpr = "[" & (TryCast(column, GridViewDataColumn)).FieldName & "] Like '%" & searchString & "%'"
                    Else
                        fExpr = fExpr & "OR " & "[" & (TryCast(column, GridViewDataColumn)).FieldName & "] Like '%" & searchString & "%'"
                    End If
                End If
            Next column

            ASPxGridView1.FilterExpression = fExpr

        End If

        Session("searchText") = searchString
    End Sub

    Protected Sub ASPxGridView1_CustomColumnDisplayText(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridView.ASPxGridViewColumnDisplayTextEventArgs) Handles ASPxGridView1.CustomColumnDisplayText
        Dim searchText As String = searchTxt.Text
        Dim highlightedText As String = e.Value.ToString()

        If (Not highlightedText.Contains(searchText)) OrElse searchText Is Nothing OrElse searchText = String.Empty Then
            Return
        End If
        e.DisplayText = highlightedText.Replace(searchText, "<span class='highlight'>" & searchText & "</span>")

    End Sub

    Protected Sub ASPxButton1_Click(sender As Object, e As EventArgs)

    End Sub
End Class