Imports System.Data.Odbc
Public Class ERPLogin
    Inherits System.Web.UI.Page

    Public Function EncryptTripleDES(ByVal sIn As String, ByVal sKey As String) As String
        Dim DES As New System.Security.Cryptography.TripleDESCryptoServiceProvider
        Dim hashMD5 As New System.Security.Cryptography.MD5CryptoServiceProvider

        Try
            ' scramble the key
            sKey = ScrambleKey(sKey)
            ' Compute the MD5 hash.
            DES.Key = hashMD5.ComputeHash(System.Text.ASCIIEncoding.ASCII.GetBytes(sKey))
            ' Set the cipher mode.
            DES.Mode = System.Security.Cryptography.CipherMode.ECB
            ' Create the encryptor.
            Dim DESEncrypt As System.Security.Cryptography.ICryptoTransform = DES.CreateEncryptor()
            ' Get a byte array of the string.
            Dim Buffer As Byte() = System.Text.ASCIIEncoding.ASCII.GetBytes(sIn)
            ' Transform and return the string.
            Return Convert.ToBase64String(DESEncrypt.TransformFinalBlock(Buffer, 0, Buffer.Length))
        Catch ex As Exception
            EncryptTripleDES = ""
            MsgBox(ex.Message)
        End Try

    End Function

    Private Function ScrambleKey(ByVal v_strKey As String) As String
        Dim sbKey As New System.Text.StringBuilder
        Dim intPtr As Integer

        Try
            For intPtr = 1 To v_strKey.Length
                Dim intIn As Integer = v_strKey.Length - intPtr + 1
                sbKey.Append(Mid(v_strKey, intIn, 1))
            Next

            Dim strKey As String = sbKey.ToString

            Return sbKey.ToString
        Catch ex As Exception
            ScrambleKey = ""
            MsgBox(ex.Message)
        End Try

    End Function


    'Protected Sub btnLogin_Click(sender As Object, e As EventArgs) Handles btnLogin.Click
    '    Dim adapter As OdbcDataAdapter
    '    Dim ERPConnStr As String
    '    Dim SqlStr As String
    '    Dim dt As New DataTable

    '    Try
    '        ERPConnStr = ConfigurationManager.ConnectionStrings("ERPConnStr").ConnectionString
    '        objSQLConn.ConnectionString = ERPConnStr
    '        objSQLConn.Open()

    '        'SqlStr = "select ID_User from tbuser where ID_User = '" & txtUserID.Text & "' and Password = '" & EncryptTripleDES(txtPass.Text, "[?NovU_0<1.3]->{R@Dya}") & "'"
    '        SqlStr = "select ID_User from tbuser where ID_User = '" & txtIDUser.Text & "' and Password = '" & EncryptTripleDES(txtPassword.Text, "[?NovU_0<1.3]->{R@Dya}") & "'"
    '        adapter = New OdbcDataAdapter(SqlStr, objSQLConn)
    '        adapter.Fill(dt)
    '        adapter.Dispose()

    '        If dt.Rows(0).Item("ID_User") <> "" Then
    '            Session("spvUser") = dt.Rows(0).Item("ID_User")
    '            Server.Transfer("ERPUserMenu.aspx")
    '        Else
    '            ShowPopUpMsg("User tidak terdaftar", Me.Page, Me.GetType())
    '        End If

    '    Catch ex As Exception
    '        ShowPopUpMsg("Error occurred: " & ex.Message, Me.Page, Me.GetType())
    '    End Try
    'End Sub

    Private Sub ERPLogin_Unload(sender As Object, e As System.EventArgs) Handles Me.Unload
        objSQLConn.Close()
    End Sub

    Protected Sub btn_login_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btn_login.Click
        Dim IP As String
        IP = Mid(HiddenField1.Value, 8, 15)
        'IP = Mid(HiddenField1.Value, 8, 12)
        Dim cnn As New OdbcConnection(System.Configuration.ConfigurationManager.ConnectionStrings("ERPConnStr").ConnectionString)
        cnn.Open()
        '==== CEK SITE ADDRES ====
        'If IP = "116.197.133.250" Then
        '    'If IP = "192.168.1.10" Then
        '    Dim cmdGetALLOW As New OdbcCommand, daGetALLOW As New OdbcDataAdapter, tblGetALLOW As New DataTable
        '    With cmdGetALLOW
        '        .Connection = cnn
        '        .CommandType = CommandType.Text
        '        .CommandText = "SELECT ID_USER FROM TbAllowLoginERP WHERE ID_USER='" & txtIDUser.Text & "' "
        '        daGetALLOW.SelectCommand = cmdGetALLOW
        '        daGetALLOW.Fill(tblGetALLOW)
        '    End With

        '    If tblGetALLOW.Rows.Count = 0 Then
        '        ShowPopUpMsg("User tidak terdaftar", Me.Page, Me.GetType())
        '        Exit Sub
        '        cnn.Close()
        '    End If


        'End If



        Dim adapter As OdbcDataAdapter
        Dim ERPConnStr As String
        Dim SqlStr As String
        Dim dt As New DataTable

        Try
            ERPConnStr = ConfigurationManager.ConnectionStrings("ERPConnStr").ConnectionString
            objSQLConn.ConnectionString = ERPConnStr
            objSQLConn.Open()

            SqlStr = "select top 1 ID_User, NM_User, LOC_ID, DeptID, NIK,WAREHOUSEID from tbuser where ID_User = '" & txtIDUser.Text & "' and Password = '" & EncryptTripleDES(txtPassword.Text, "[?NovU_0<1.3]->{R@Dya}") & "'"
            adapter = New OdbcDataAdapter(SqlStr, objSQLConn)
            adapter.Fill(dt)
            adapter.Dispose()
            Session("spvUser") = ""
            Session("NM_User") = ""
            Session("Loc_Id") = ""
            Session("Dept_ID") = ""
            Session("NIK") = ""
            Session("WAREHOUSEID") = ""
            If dt.Rows(0).Item("ID_User") <> "" Then
                Session("spvUser") = dt.Rows(0).Item("ID_User")
                Session("NM_User") = dt.Rows(0).Item("NM_User")
                Session("Loc_Id") = dt.Rows(0).Item("LOC_ID")
                Session("Dept_ID") = dt.Rows(0).Item("DeptID")
                Session("NIK") = dt.Rows(0).Item("NIK")
                Session("WAREHOUSEID") = dt.Rows(0).Item("WAREHOUSEID")
                Server.Transfer("ERPUserMenu.aspx")
            Else
                ShowPopUpMsg("User tidak terdaftar", Me.Page, Me.GetType())
            End If
            dt.Dispose()
        Catch ex As Exception
            dt.Dispose()
            ShowPopUpMsg("Error occurred: " & ex.Message, Me.Page, Me.GetType())
        End Try


    End Sub
End Class