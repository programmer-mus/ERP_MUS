Imports System.Data.Odbc

Public Class StockInFrm
    Inherits System.Web.UI.Page
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            If IsNothing(Session("spvUser")) Then
                Response.Redirect("~/ERPLogin.aspx")
            End If
        End If
    End Sub
    Dim insertParameters As New List(Of OdbcParameter)
    Dim strModeOld As String = ""

    Private Sub ShowPopUpMsg(msg As String)
        Dim sb As New StringBuilder
        sb.Append("alert('")
        sb.Append(msg.Replace("\n", "\\n").Replace("\r", "").Replace("'", "\\'"))
        sb.Append("');")
        ScriptManager.RegisterStartupScript(Me.Page, Me.GetType(), "showalert", sb.ToString(), True)
    End Sub

    Protected Sub OKButton_Click(sender As Object, e As EventArgs) Handles OKButton.Click
        Dim txtPartID As TextBox = DetailsView1.FindControl("TextBox8")

        txtPartID.Text = GridView3.SelectedDataKey.Item("PartID").ToString()
    End Sub

    Private Sub DetailsView1_ItemDeleting(sender As Object, e As System.Web.UI.WebControls.DetailsViewDeleteEventArgs) Handles DetailsView1.ItemDeleting
        Dim dv As DataView = SqlDataSource2.Select(DataSourceSelectArguments.Empty)

        dv.RowFilter = "StockInID = '" & e.Keys(0) & "'"

        If (dv.Count > 0) Then
            ShowPopUpMsg("Hapus Detail terlebih dahulu!")
            e.Cancel = True
        End If

        Dim strVal As String = "®" & e.Keys(0) & "®" & e.Values(0) & "®" & e.Values(1) & "®" & e.Values(2) & "®"
        InsHistory(Session("spvUser"), System.IO.Path.GetFileName(Request.PhysicalPath), "Del", "TbStockIn", strVal)

    End Sub


    Private Sub DetailsView1_ItemInserting(sender As Object, e As System.Web.UI.WebControls.DetailsViewInsertEventArgs) Handles DetailsView1.ItemInserting
        Dim dv As DataView = SqlDataSource1.Select(DataSourceSelectArguments.Empty)


        dv.RowFilter = "StockInID='" & e.Values(0) & "'"

        If (dv.Count > 0) Then
            ShowPopUpMsg("Kode Pemasukan Sudah ada!")
            e.Cancel = True
        End If

        Dim strVal As String = "®" & e.Values(0) & "®" & e.Values(1) & "®" & e.Values(2) & "®" & e.Values(3) & "®"
        InsHistory(Session("spvUser"), System.IO.Path.GetFileName(Request.PhysicalPath), "Ins", "TbStockIn", strVal)
    End Sub

    Private Sub DetailsView1_ItemUpdating(sender As Object, e As System.Web.UI.WebControls.DetailsViewUpdateEventArgs) Handles DetailsView1.ItemUpdating

        Dim strVal As String = "®" & e.Keys(0) & "®" & e.OldValues(0) & "®" & e.OldValues(1) & "®" & e.OldValues(2) & "® §§§§§§ ®" & e.Keys(0) & "®" & e.NewValues(0) & "®" & e.NewValues(1) & "®" & e.NewValues(2) & "®"
        InsHistory(Session("spvUser"), System.IO.Path.GetFileName(Request.PhysicalPath), "Upd", "TbStockIn", strVal)
    End Sub


    Private Sub DetailsView1_ModeChanged(sender As Object, e As System.EventArgs) Handles DetailsView1.ModeChanged
        If strModeOld = "Insert" And DetailsView1.CurrentMode.ToString() = "ReadOnly" Then
            Dim dv As DataView = SqlDataSource1.Select(DataSourceSelectArguments.Empty)
            Dim txtStockInID As TextBox = DetailsView1.FindControl("TextBox1")

            If (IsDBNull(dv) = False) Then
                dv.Sort = "StockInID"

                Dim index As Integer = dv.Find(txtStockInID.Text)
                If (index > 0) Then
                    DetailsView1.PageIndex = index
                Else
                    DetailsView1.PageIndex = 0
                End If
                DetailsView1.DataBind()
            End If
        End If

        strModeOld = DetailsView1.CurrentMode.ToString()
    End Sub

    Protected Sub GridView1_RowCommand(sender As Object, e As System.Web.UI.WebControls.GridViewCommandEventArgs) Handles GridView1.RowCommand
        Try
            If e.CommandName = "NoDataAdd" Then
                Dim lblStockInID As Label = DetailsView1.FindControl("Label2")
                Dim txtNDProductID As TextBox = GridView1.Controls(0).Controls(0).FindControl("txtNDProductID")
                Dim txtNDQty As TextBox = GridView1.Controls(0).Controls(0).FindControl("txtNDQty")
                Dim txtNDUnitPrice As TextBox = GridView1.Controls(0).Controls(0).FindControl("txtNDUnitPrice")

                Dim spStockInID As New OdbcParameter("StockInID", SqlDbType.VarChar, 10)
                spStockInID.Direction = ParameterDirection.Input
                spStockInID.Value = lblStockInID.Text
                insertParameters.Add(spStockInID)

                Dim spProductID As New OdbcParameter("ProductID", SqlDbType.VarChar, 20)
                spProductID.Direction = ParameterDirection.Input
                spProductID.Value = txtNDProductID.Text
                insertParameters.Add(spProductID)

                Dim spQty As New OdbcParameter("Quantity", SqlDbType.Decimal)
                spQty.Direction = ParameterDirection.Input
                spQty.Value = txtNDQty.Text
                insertParameters.Add(spQty)

                Dim spUnitPrice As New OdbcParameter("UnitPrice", SqlDbType.Decimal)
                spUnitPrice.Direction = ParameterDirection.Input
                spUnitPrice.Value = txtNDUnitPrice.Text
                insertParameters.Add(spUnitPrice)

                Dim spTotal As New OdbcParameter("Total", SqlDbType.Decimal)
                spTotal.Direction = ParameterDirection.Input
                spTotal.Value = txtNDQty.Text * txtNDUnitPrice.Text
                insertParameters.Add(spTotal)

                Dim spIdx As New OdbcParameter("Idx", SqlDbType.VarChar)
                spIdx.Direction = ParameterDirection.Input
                spIdx.Value = lblStockInID.Text & "0000"
                insertParameters.Add(spIdx)

                SqlDataSource2.Insert()
            ElseIf e.CommandName = "Add" Then
                Dim dv As DataView = SqlDataSource2.Select(DataSourceSelectArguments.Empty)
                Dim txtProductID As TextBox = GridView1.FooterRow.FindControl("txtProductID")
                Dim lblStockInID As Label = DetailsView1.FindControl("Label2")
                Dim txtQty As TextBox = GridView1.FooterRow.FindControl("txtQty")
                Dim txtUnitPrice As TextBox = GridView1.FooterRow.FindControl("txtUnitPrice")


                dv.RowFilter = "ProductID = '" & txtProductID.Text & "'"

                If (dv.Count > 0) Then
                    ShowPopUpMsg("Kode Barang Sudah ada!")
                Else
                    Dim spStockInID As New OdbcParameter("StockInID", SqlDbType.VarChar, 10)
                    spStockInID.Direction = ParameterDirection.Input
                    spStockInID.Value = lblStockInID.Text
                    insertParameters.Add(spStockInID)

                    Dim spProductID As New OdbcParameter("ProductID", SqlDbType.VarChar, 20)
                    spProductID.Direction = ParameterDirection.Input
                    spProductID.Value = txtProductID.Text
                    insertParameters.Add(spProductID)

                    Dim spQty As New OdbcParameter("Quantity", SqlDbType.Decimal)
                    spQty.Direction = ParameterDirection.Input
                    spQty.Value = txtQty.Text
                    insertParameters.Add(spQty)

                    Dim spUnitPrice As New OdbcParameter("UnitPrice", SqlDbType.Decimal)
                    spUnitPrice.Direction = ParameterDirection.Input
                    spUnitPrice.Value = txtUnitPrice.Text
                    insertParameters.Add(spUnitPrice)

                    Dim spTotal As New OdbcParameter("Total", SqlDbType.Decimal)
                    spTotal.Direction = ParameterDirection.Input
                    spTotal.Value = txtQty.Text * txtUnitPrice.Text
                    insertParameters.Add(spTotal)

                    'Dim dv As DataView = SqlDataSource2.Select(DataSourceSelectArguments.Empty)
                    dv.RowFilter = "StockInID = '" & lblStockInID.Text & "'"
                    dv.Sort = "Idx DESC"
                    Dim numIdx As String = Right(dv(0).Item("Idx").ToString(), 4)
                    Dim nextNumIdx As Integer = CType(numIdx, Integer) + 1
                    Dim nextIdx As String = Nothing

                    Select Case Len(nextNumIdx.ToString)
                        Case 1
                            nextIdx = String.Concat("000", nextNumIdx.ToString)
                        Case 2
                            nextIdx = String.Concat("00", nextNumIdx.ToString)
                        Case 3
                            nextIdx = String.Concat("0", nextNumIdx.ToString)
                        Case Else
                            nextIdx = nextNumIdx.ToString
                    End Select


                    Dim spIdx As New OdbcParameter("idx", SqlDbType.VarChar)
                    spIdx.Direction = ParameterDirection.Input
                    spIdx.Value = lblStockInID.Text & "®" & nextIdx
                    insertParameters.Add(spIdx)


                    SqlDataSource2.Insert()
                End If

            End If

        Catch ex As Exception
            ShowPopUpMsg(ex.Message)
        End Try
    End Sub

    Private Sub SqlDataSource2_Inserting(sender As Object, e As System.Web.UI.WebControls.SqlDataSourceCommandEventArgs) Handles SqlDataSource2.Inserting
        e.Command.Parameters.Clear()

        For Each p As OdbcParameter In insertParameters
            e.Command.Parameters.Add(p)
        Next
    End Sub

    Private Sub StockInFrm_Load(sender As Object, e As System.EventArgs) Handles Me.Load
        If Session("spvUser") Is Nothing Then
            Server.Transfer("UnRegistered.aspx")
        End If
    End Sub

    Private Sub GridView1_RowUpdating(sender As Object, e As System.Web.UI.WebControls.GridViewUpdateEventArgs) Handles GridView1.RowUpdating
        e.NewValues(3) = e.NewValues(1) * e.NewValues(2)
    End Sub

    Private Sub DetailsView1_PageIndexChanged(sender As Object, e As System.EventArgs) Handles DetailsView1.PageIndexChanged
        DetailsView1.DataBind()
    End Sub
End Class