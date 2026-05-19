<%@ Page Language="VB" AutoEventWireup="false" %>
<%@ Import Namespace="System.Data.Odbc" %>
<%@ Import Namespace="System.Data" %>
<%
    Dim connString As String = System.Configuration.ConfigurationManager.ConnectionStrings("ERPConnStr").ConnectionString
    Dim cnn As New OdbcConnection(connString)
    Try
        cnn.Open()
        Response.Write("<h3>OB_ORV_HEADER columns</h3>")
        Dim cmd As New OdbcCommand("SELECT TOP 1 * FROM OB_ORV_HEADER", cnn)
        Dim reader As OdbcDataReader = cmd.ExecuteReader(CommandBehavior.SchemaOnly)
        Dim table As DataTable = reader.GetSchemaTable()
        For Each row As DataRow In table.Rows
            Response.Write(row("ColumnName").ToString() & " - " & row("DataType").ToString() & "<br/>")
        Next
        reader.Close()

        Response.Write("<h3>OB_ORV_DETAIL columns</h3>")
        cmd.CommandText = "SELECT TOP 1 * FROM OB_ORV_DETAIL"
        reader = cmd.ExecuteReader(CommandBehavior.SchemaOnly)
        table = reader.GetSchemaTable()
        For Each row As DataRow In table.Rows
            Response.Write(row("ColumnName").ToString() & " - " & row("DataType").ToString() & "<br/>")
        Next
        reader.Close()

        Response.Write("<h3>Other Work Order Tables</h3>")
        cmd.CommandText = "SELECT table_name FROM SYSTAB WHERE table_name LIKE '%WO%'"
        reader = cmd.ExecuteReader()
        While reader.Read()
            Response.Write(reader("table_name").ToString() & "<br/>")
        End While
        reader.Close()

    Catch ex As Exception
        Response.Write("Error: " & ex.Message)
    Finally
        cnn.Close()
    End Try
%>
