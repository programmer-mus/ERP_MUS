<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="UnRegistered.aspx.vb" Inherits="ERP.UnRegistered" %>

<%@ Register Assembly="DevExpress.Web.ASPxGridView.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web.ASPxGridView" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.ASPxEditors.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web.ASPxEditors" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <table style="width: 100%;">
            <tr>
                <td width="300px" align="right">
                        <dx:ASPxTextBox ID="searchTxt" runat="server" Width="100%">
                        </dx:ASPxTextBox>
                    </td>
                <td>
                        <dx:ASPxButton ID="searchBtn" runat="server" AutoPostBack="false" Text="Search" onclick="searchBtn_Click">
                        </dx:ASPxButton>
                    </td>
            </tr>
         <tr>
            <td colspan="2"  >
                <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" 
                    DataSourceID="SqlDataSource2" KeyFieldName="ID_User">
                    <Columns>
                        <dx:GridViewCommandColumn ButtonType="Button" VisibleIndex="0">
                            <EditButton Visible="True">
                            </EditButton>
                            <NewButton Visible="True">
                            </NewButton>
                            <DeleteButton Visible="True">
                            </DeleteButton>
                            <ClearFilterButton Visible="True">
                            </ClearFilterButton>
                        </dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="ID_User" VisibleIndex="1">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="NM_User" VisibleIndex="2">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Password" VisibleIndex="3">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="LOC_ID" VisibleIndex="4">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="DeptID" VisibleIndex="5">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="NIK" VisibleIndex="6">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Email" VisibleIndex="7">
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="WAREHOUSEID" VisibleIndex="8">
                        </dx:GridViewDataTextColumn>
                    </Columns>
                    <Settings ShowFilterRow="True" />
                </dx:ASPxGridView>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                    ConflictDetection="CompareAllValues" 
                    ConnectionString="<%$ ConnectionStrings:ERPConnStrSQL %>" 
                    DeleteCommand="DELETE FROM [TbUser] WHERE [ID_User] = @original_ID_User AND [NM_User] = @original_NM_User AND [Password] = @original_Password AND [LOC_ID] = @original_LOC_ID AND [DeptID] = @original_DeptID AND (([NIK] = @original_NIK) OR ([NIK] IS NULL AND @original_NIK IS NULL)) AND (([Email] = @original_Email) OR ([Email] IS NULL AND @original_Email IS NULL)) AND (([WAREHOUSEID] = @original_WAREHOUSEID) OR ([WAREHOUSEID] IS NULL AND @original_WAREHOUSEID IS NULL))" 
                    InsertCommand="INSERT INTO [TbUser] ([ID_User], [NM_User], [Password], [LOC_ID], [DeptID], [NIK], [Email], [WAREHOUSEID]) VALUES (@ID_User, @NM_User, @Password, @LOC_ID, @DeptID, @NIK, @Email, @WAREHOUSEID)" 
                    OldValuesParameterFormatString="original_{0}" 
                    SelectCommand="SELECT * FROM [TbUser] ORDER BY [ID_User]" 
                    UpdateCommand="UPDATE [TbUser] SET [NM_User] = @NM_User, [Password] = @Password, [LOC_ID] = @LOC_ID, [DeptID] = @DeptID, [NIK] = @NIK, [Email] = @Email, [WAREHOUSEID] = @WAREHOUSEID WHERE [ID_User] = @original_ID_User AND [NM_User] = @original_NM_User AND [Password] = @original_Password AND [LOC_ID] = @original_LOC_ID AND [DeptID] = @original_DeptID AND (([NIK] = @original_NIK) OR ([NIK] IS NULL AND @original_NIK IS NULL)) AND (([Email] = @original_Email) OR ([Email] IS NULL AND @original_Email IS NULL)) AND (([WAREHOUSEID] = @original_WAREHOUSEID) OR ([WAREHOUSEID] IS NULL AND @original_WAREHOUSEID IS NULL))">
                    <DeleteParameters>
                        <asp:Parameter Name="original_ID_User" Type="String" />
                        <asp:Parameter Name="original_NM_User" Type="String" />
                        <asp:Parameter Name="original_Password" Type="String" />
                        <asp:Parameter Name="original_LOC_ID" Type="String" />
                        <asp:Parameter Name="original_DeptID" Type="String" />
                        <asp:Parameter Name="original_NIK" Type="String" />
                        <asp:Parameter Name="original_Email" Type="String" />
                        <asp:Parameter Name="original_WAREHOUSEID" Type="String" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="ID_User" Type="String" />
                        <asp:Parameter Name="NM_User" Type="String" />
                        <asp:Parameter Name="Password" Type="String" />
                        <asp:Parameter Name="LOC_ID" Type="String" />
                        <asp:Parameter Name="DeptID" Type="String" />
                        <asp:Parameter Name="NIK" Type="String" />
                        <asp:Parameter Name="Email" Type="String" />
                        <asp:Parameter Name="WAREHOUSEID" Type="String" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="NM_User" Type="String" />
                        <asp:Parameter Name="Password" Type="String" />
                        <asp:Parameter Name="LOC_ID" Type="String" />
                        <asp:Parameter Name="DeptID" Type="String" />
                        <asp:Parameter Name="NIK" Type="String" />
                        <asp:Parameter Name="Email" Type="String" />
                        <asp:Parameter Name="WAREHOUSEID" Type="String" />
                        <asp:Parameter Name="original_ID_User" Type="String" />
                        <asp:Parameter Name="original_NM_User" Type="String" />
                        <asp:Parameter Name="original_Password" Type="String" />
                        <asp:Parameter Name="original_LOC_ID" Type="String" />
                        <asp:Parameter Name="original_DeptID" Type="String" />
                        <asp:Parameter Name="original_NIK" Type="String" />
                        <asp:Parameter Name="original_Email" Type="String" />
                        <asp:Parameter Name="original_WAREHOUSEID" Type="String" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>
