<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="StockInFrm.aspx.vb" Inherits="ERP.StockInFrm" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style type="text/css">

        .style2
        {
            width: 606px;
            height: 163px;
        }
        .style3
        {
            width: 500px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <asp:DetailsView ID="DetailsView1" runat="server" AllowPaging="True" 
        AutoGenerateRows="False" BackColor="LightGoldenrodYellow" BorderColor="Tan" 
        BorderWidth="1px" CellPadding="2" DataKeyNames="StockInID" 
        DataSourceID="SqlDataSource1" ForeColor="Black" GridLines="None" Height="50px" 
        Width="567px">
        <AlternatingRowStyle BackColor="PaleGoldenrod" />
        <EditRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
        <EmptyDataTemplate>
            <asp:Button ID="InsertButton" runat="server" CommandName="New" Text="New" />
        </EmptyDataTemplate>
        <Fields>
            <asp:TemplateField HeaderText="Kode Pemasukan" SortExpression="StockInID">
                <EditItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("StockInID") %>'></asp:Label>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("StockInID") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ControlToValidate="TextBox1" Display="Dynamic" 
                        ErrorMessage="RequiredFieldValidator" ForeColor="Red" 
                        ValidationGroup="ModifiedVal">Harus Diisi!</asp:RequiredFieldValidator>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("StockInID") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Tanggal" SortExpression="StockInDate">
                <EditItemTemplate>
                    <asp:Label ID="Label7" runat="server" 
                        Text='<%# Bind("StockInDate", "{0:d}") %>'></asp:Label>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                        <ContentTemplate>
                            <asp:TextBox ID="TextBox9" runat="server" 
                                Text='<%# Bind("StockInDate", "{0:d}") %>'></asp:TextBox>
                            <asp:CalendarExtender ID="TextBox9_CalendarExtender" runat="server" 
                                TargetControlID="TextBox9">
                                                    </asp:CalendarExtender>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" 
                        Text='<%# Bind("StockInDate", "{0:d}") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Kode Bagian" SortExpression="PartID">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("PartID") %>'></asp:TextBox>
                    <asp:Button ID="btnVwPart" runat="server" Text="View" />
                    <asp:ModalPopupExtender ID="btnVwPart_ModalPopupExtender" runat="server" 
                        BackgroundCssClass="modalBackground" PopupControlID="ModalPanel" 
                        TargetControlID="btnVwPart">
                                            </asp:ModalPopupExtender>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ControlToValidate="TextBox8" ErrorMessage="RequiredFieldValidator" 
                        ForeColor="Red" ValidationGroup="ModifiedVal">Harus Diisi!</asp:RequiredFieldValidator>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <asp:TextBox ID="TextBox8" runat="server" Text='<%# Bind("PartID") %>'></asp:TextBox>
                    <asp:Button ID="btnVwPart" runat="server" Text="View" />
                    <asp:ModalPopupExtender ID="btnVwPart_ModalPopupExtender0" runat="server" 
                        BackgroundCssClass="modalBackground" PopupControlID="ModalPanel" 
                        TargetControlID="btnVwPart">
                                            </asp:ModalPopupExtender>
                    <asp:RequiredFieldValidator ID="RFV4" runat="server" 
                        ControlToValidate="TextBox8" ErrorMessage="RFV4" ForeColor="Red" 
                        ValidationGroup="ModifiedVal">Harus Diisi!</asp:RequiredFieldValidator>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label13" runat="server" Text='<%# Bind("PartID") %>'></asp:Label>
                    <asp:Button ID="btnVwPart" runat="server" Enabled="False" Text="View" />
                    <asp:ModalPopupExtender ID="btnVwPart_ModalPopupExtender1" runat="server" 
                        BackgroundCssClass="modalBackground" OkControlID="OKButton" 
                        PopupControlID="ModalPanel" TargetControlID="btnVwPart">
                                            </asp:ModalPopupExtender>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="Description" HeaderText="Keterangan" 
                SortExpression="Description" />
            <asp:TemplateField HeaderText="Grand Total" SortExpression="grandtotal">
                <EditItemTemplate>
                    <asp:Label ID="Label12" runat="server" Text='<%# Bind("grandtotal") %>'></asp:Label>
                </EditItemTemplate>
                <InsertItemTemplate>
                    <asp:Label ID="Label14" runat="server" Text='<%# Bind("grandtotal") %>'></asp:Label>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("grandtotal") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField ShowHeader="False">
                <EditItemTemplate>
                    <asp:Button ID="Button1" runat="server" CausesValidation="True" 
                        CommandName="Update" Text="Update" />
                    &nbsp;<asp:Button ID="Button2" runat="server" CausesValidation="False" 
                        CommandName="Cancel" Text="Cancel" />
                </EditItemTemplate>
                <InsertItemTemplate>
                    <asp:Button ID="Button4" runat="server" CausesValidation="True" 
                        CommandName="Insert" Text="Insert" />
                    &nbsp;<asp:Button ID="Button5" runat="server" CausesValidation="False" 
                        CommandName="Cancel" Text="Cancel" />
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:Button ID="Button6" runat="server" CausesValidation="False" 
                        CommandName="New" Text="New" />
                    <asp:Button ID="Button7" runat="server" CausesValidation="False" 
                        CommandName="Edit" Text="Edit" />
                    <asp:Button ID="Button3" runat="server" CausesValidation="False" 
                        CommandName="Delete" Text="Delete" />
                </ItemTemplate>
            </asp:TemplateField>
        </Fields>
        <FooterStyle BackColor="Tan" />
        <HeaderStyle BackColor="Tan" Font-Bold="True" />
        <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" 
            HorizontalAlign="Center" />
    </asp:DetailsView>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" 
        AllowSorting="True" AutoGenerateColumns="False" 
        BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" 
        CellPadding="2" DataKeyNames="idx" DataSourceID="SqlDataSource2" 
        ForeColor="Black" GridLines="None" ShowFooter="True" Width="920px">
        <AlternatingRowStyle BackColor="PaleGoldenrod" />
        <Columns>
            <asp:BoundField DataField="StockInID" HeaderText="StockInID" 
                SortExpression="StockInID" Visible="False" />
            <asp:TemplateField HeaderText="Kode Barang" SortExpression="ProductID">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox11" runat="server" Enabled="False" 
                        Text='<%# Bind("ProductID") %>'></asp:TextBox>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtProductID" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                        ControlToValidate="txtProductID" ErrorMessage="Kode Barang Harus Diisi!" 
                        ForeColor="Red" ValidationGroup="AddDetVal">*</asp:RequiredFieldValidator>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label16" runat="server" Text='<%# Bind("ProductID") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Quantity" SortExpression="Quantity">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Quantity") %>'></asp:TextBox>
                    <asp:RangeValidator ID="RV8" runat="server" ControlToValidate="TextBox3" 
                        ErrorMessage="Qty Tidak Valid!" ForeColor="Red" MaximumValue="9999999" 
                        MinimumValue="1" Type="Integer" ValidationGroup="EditDetVal">*</asp:RangeValidator>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtQty" runat="server">0</asp:TextBox>
                    <asp:RangeValidator ID="RV2" runat="server" ControlToValidate="txtQty" 
                        ErrorMessage="Qty Tidak Valid!" ForeColor="Red" MaximumValue="9999999" 
                        MinimumValue="1" Type="Integer" ValidationGroup="AddDetVal">*</asp:RangeValidator>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("Quantity") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Harga Satuan" SortExpression="unitprice">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("unitprice") %>'></asp:TextBox>
                    <asp:RangeValidator ID="RV9" runat="server" ControlToValidate="TextBox4" 
                        ErrorMessage="Harga Satuan Tidak Valid!" ForeColor="Red" 
                        MaximumValue="99999999999999" MinimumValue="1" Type="Currency" 
                        ValidationGroup="EditDetVal">*</asp:RangeValidator>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtUnitPrice" runat="server">0</asp:TextBox>
                    <asp:RangeValidator ID="RV1" runat="server" ControlToValidate="txtUnitPrice" 
                        ErrorMessage="Harga Satuan Tidak Valid!" ForeColor="Red" 
                        MaximumValue="99999999999999" MinimumValue="1" Type="Currency" 
                        ValidationGroup="AddDetVal">*</asp:RangeValidator>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("unitprice") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Total" SortExpression="total">
                <EditItemTemplate>
                    <asp:TextBox ID="TextBox5" runat="server" Enabled="False" 
                        Text='<%# Bind("total") %>'></asp:TextBox>
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("total") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="idx" SortExpression="idx">
                <EditItemTemplate>
                    <asp:Label ID="Label17" runat="server" Text='<%# Eval("idx") %>'></asp:Label>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:Label ID="lblidx" runat="server"></asp:Label>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label18" runat="server" Text='<%# Bind("idx") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField ShowHeader="False">
                <EditItemTemplate>
                    <asp:Button ID="Button8" runat="server" CausesValidation="True" 
                        CommandName="Update" Text="Update" ValidationGroup="EditDetVal" />
                    &nbsp;<asp:Button ID="Button9" runat="server" CausesValidation="False" 
                        CommandName="Cancel" Text="Cancel" />
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:Button ID="Button10" runat="server" CommandName="Add" Height="26px" 
                        Text="Add" ValidationGroup="AddDetVal" Width="141px" />
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Button ID="Button11" runat="server" CausesValidation="False" 
                        CommandName="Edit" Text="Edit" />
                    &nbsp;<asp:Button ID="Button3" runat="server" CausesValidation="False" 
                        CommandName="Delete" Text="Delete" />
                    <asp:ConfirmButtonExtender ID="Button3_ConfirmButtonExtender" runat="server" 
                        ConfirmText="Data akan dihapus, apakah anda yakin?" TargetControlID="Button3">
                    </asp:ConfirmButtonExtender>
                    &nbsp;<asp:Button ID="Button13" runat="server" CausesValidation="False" 
                        CommandName="Select" Text="Select" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
        <EmptyDataTemplate>
            Kode Barang :
            <asp:TextBox ID="txtNDProductID" runat="server"></asp:TextBox>
            &nbsp;<asp:RequiredFieldValidator ID="RFV5" runat="server" 
                ControlToValidate="txtNDProductID" ErrorMessage="Kode Barang Harus Diisi!" 
                ForeColor="Red" ValidationGroup="AddNDDetVal">*</asp:RequiredFieldValidator>
            Qty :
            <asp:TextBox ID="txtNDQty" runat="server">0</asp:TextBox>
            &nbsp;<asp:RangeValidator ID="RV6" runat="server" ControlToValidate="txtNDQty" 
                ErrorMessage="Qty Tidak Valid!" ForeColor="Red" MaximumValue="9999999" 
                MinimumValue="1" Type="Integer" ValidationGroup="AddNDDetVal">*</asp:RangeValidator>
            Harga Satuan :
            <asp:TextBox ID="txtNDUnitPrice" runat="server">0</asp:TextBox>
            <asp:RangeValidator ID="RV7" runat="server" ControlToValidate="txtNDUnitPrice" 
                ErrorMessage="Harga Satuan Tidak Valid!" ForeColor="Red" 
                MaximumValue="99999999999999" MinimumValue="1" Type="Currency" 
                ValidationGroup="AddNDDetVal">*</asp:RangeValidator>
            &nbsp;<asp:Button ID="btnNDAdd" runat="server" CommandName="NoDataAdd" Text="Add" 
                ValidationGroup="AddNDDetVal" />
        </EmptyDataTemplate>
        <FooterStyle BackColor="Tan" />
        <HeaderStyle BackColor="Tan" Font-Bold="True" />
        <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" 
            HorizontalAlign="Center" />
        <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
        <SortedAscendingCellStyle BackColor="#FAFAE7" />
        <SortedAscendingHeaderStyle BackColor="#DAC09E" />
        <SortedDescendingCellStyle BackColor="#E1DB9C" />
        <SortedDescendingHeaderStyle BackColor="#C2A47B" />
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConflictDetection="CompareAllValues" 
        ConnectionString="<%$ ConnectionStrings:ERPConnStr %>" 
        DeleteCommand="DELETE FROM [tbstockin] WHERE [StockInID] = ? AND [StockInDate] = ? AND (([PartID] = ?) OR ([PartID] IS NULL AND ? IS NULL)) AND (([Description] = ?) OR ([Description] IS NULL AND ? IS NULL)) AND (([grandtotal] = ?) OR ([grandtotal] IS NULL AND ? IS NULL))" 
        InsertCommand="INSERT INTO [tbstockin] ([StockInID], [StockInDate], [PartID], [Description], [grandtotal]) VALUES (?, ?, ?, ?, ?)" 
        OldValuesParameterFormatString="original_{0}" 
        ProviderName="<%$ ConnectionStrings:ERPConnStr.ProviderName %>" 
        SelectCommand="SELECT * FROM [tbstockin] ORDER BY [StockInID]" 
        UpdateCommand="UPDATE [tbstockin] SET [StockInDate] = ?, [PartID] = ?, [Description] = ?, [grandtotal] = ? WHERE [StockInID] = ? AND [StockInDate] = ? AND (([PartID] = ?) OR ([PartID] IS NULL AND ? IS NULL)) AND (([Description] = ?) OR ([Description] IS NULL AND ? IS NULL)) AND (([grandtotal] = ?) OR ([grandtotal] IS NULL AND ? IS NULL))">
        <DeleteParameters>
            <asp:Parameter Name="original_StockInID" Type="String" />
            <asp:Parameter Name="original_StockInDate" Type="DateTime" />
            <asp:Parameter Name="original_PartID" Type="String" />
            <asp:Parameter Name="original_PartID" Type="String" />
            <asp:Parameter Name="original_Description" Type="String" />
            <asp:Parameter Name="original_Description" Type="String" />
            <asp:Parameter Name="original_grandtotal" Type="Decimal" />
            <asp:Parameter Name="original_grandtotal" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="StockInID" Type="String" />
            <asp:Parameter Name="StockInDate" Type="DateTime" />
            <asp:Parameter Name="PartID" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="grandtotal" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="StockInDate" Type="DateTime" />
            <asp:Parameter Name="PartID" Type="String" />
            <asp:Parameter Name="Description" Type="String" />
            <asp:Parameter Name="grandtotal" Type="Decimal" />
            <asp:Parameter Name="original_StockInID" Type="String" />
            <asp:Parameter Name="original_StockInDate" Type="DateTime" />
            <asp:Parameter Name="original_PartID" Type="String" />
            <asp:Parameter Name="original_PartID" Type="String" />
            <asp:Parameter Name="original_Description" Type="String" />
            <asp:Parameter Name="original_Description" Type="String" />
            <asp:Parameter Name="original_grandtotal" Type="Decimal" />
            <asp:Parameter Name="original_grandtotal" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
        ConflictDetection="CompareAllValues" 
        ConnectionString="<%$ ConnectionStrings:ERPConnStr %>" 
        DeleteCommand="DELETE FROM [tbstockindetail] WHERE [idx] = ? AND [StockInID] = ? AND [ProductID] = ? AND (([Quantity] = ?) OR ([Quantity] IS NULL AND ? IS NULL)) AND (([unitprice] = ?) OR ([unitprice] IS NULL AND ? IS NULL)) AND (([total] = ?) OR ([total] IS NULL AND ? IS NULL))" 
        InsertCommand="INSERT INTO [tbstockindetail] ([StockInID], [ProductID], [Quantity], [unitprice], [total], [idx]) VALUES (?, ?, ?, ?, ?, ?)" 
        OldValuesParameterFormatString="original_{0}" 
        ProviderName="<%$ ConnectionStrings:ERPConnStr.ProviderName %>" 
        SelectCommand="SELECT * FROM [tbstockindetail] WHERE ([StockInID] = ?) ORDER BY [ProductID]" 
        
    UpdateCommand="UPDATE [tbstockindetail] SET [StockInID] = ?, [ProductID] = ?, [Quantity] = ?, [unitprice] = ?, [total] = ? WHERE [idx] = ? AND [StockInID] = ? AND [ProductID] = ? AND (([Quantity] = ?) OR ([Quantity] IS NULL AND ? IS NULL)) AND (([unitprice] = ?) OR ([unitprice] IS NULL AND ? IS NULL)) AND (([total] = ?) OR ([total] IS NULL AND ? IS NULL))">
        <DeleteParameters>
            <asp:Parameter Name="original_idx" Type="String" />
            <asp:Parameter Name="original_StockInID" Type="String" />
            <asp:Parameter Name="original_ProductID" Type="String" />
            <asp:Parameter Name="original_Quantity" Type="Decimal" />
            <asp:Parameter Name="original_Quantity" Type="Decimal" />
            <asp:Parameter Name="original_unitprice" Type="Decimal" />
            <asp:Parameter Name="original_unitprice" Type="Decimal" />
            <asp:Parameter Name="original_total" Type="Decimal" />
            <asp:Parameter Name="original_total" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="StockInID" Type="String" />
            <asp:Parameter Name="ProductID" Type="String" />
            <asp:Parameter Name="Quantity" Type="Decimal" />
            <asp:Parameter Name="unitprice" Type="Decimal" />
            <asp:Parameter Name="total" Type="Decimal" />
            <asp:Parameter Name="idx" Type="String" />
        </InsertParameters>
        <SelectParameters>
            <asp:ControlParameter ControlID="DetailsView1" Name="StockInID" 
                PropertyName="SelectedValue" Type="String" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="StockInID" Type="String" />
            <asp:Parameter Name="ProductID" Type="String" />
            <asp:Parameter Name="Quantity" Type="Decimal" />
            <asp:Parameter Name="unitprice" Type="Decimal" />
            <asp:Parameter Name="total" Type="Decimal" />
            <asp:Parameter Name="original_idx" Type="String" />
            <asp:Parameter Name="original_StockInID" Type="String" />
            <asp:Parameter Name="original_ProductID" Type="String" />
            <asp:Parameter Name="original_Quantity" Type="Decimal" />
            <asp:Parameter Name="original_Quantity" Type="Decimal" />
            <asp:Parameter Name="original_unitprice" Type="Decimal" />
            <asp:Parameter Name="original_unitprice" Type="Decimal" />
            <asp:Parameter Name="original_total" Type="Decimal" />
            <asp:Parameter Name="original_total" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" Height="38px" 
        ShowMessageBox="True" ShowSummary="False" ValidationGroup="AddDetVal" 
        Width="189px" />
    <asp:ValidationSummary ID="ValidationSummary2" runat="server" Height="41px" 
        ShowMessageBox="True" ShowSummary="False" ValidationGroup="AddNDDetVal" 
        Width="187px" />
    <asp:ValidationSummary ID="ValidationSummary3" runat="server" Height="44px" 
        ShowMessageBox="True" ShowSummary="False" ValidationGroup="EditDetVal" 
        Width="176px" />
    <asp:Panel ID="ModalPanel" runat="server" CssClass="modalPopup">
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <asp:GridView ID="GridView3" runat="server" AllowPaging="True" 
                    AllowSorting="True" AutoGenerateColumns="False" 
                    BackColor="LightGoldenrodYellow" BorderColor="Tan" BorderWidth="1px" 
                    CellPadding="2" DataKeyNames="PartID" DataSourceID="SqlDataSource4" 
                    ForeColor="Black" GridLines="None" Width="410px">
                    <AlternatingRowStyle BackColor="PaleGoldenrod" />
                    <Columns>
                        <asp:CommandField ButtonType="Button" ShowSelectButton="True" />
                        <asp:BoundField DataField="PartID" HeaderText="Kode Bagian" ReadOnly="True" 
                            SortExpression="PartID" />
                        <asp:BoundField DataField="PartName" HeaderText="Nama Bagian" 
                            SortExpression="PartName" />
                    </Columns>
                    <FooterStyle BackColor="Tan" />
                    <HeaderStyle BackColor="Tan" Font-Bold="True" />
                    <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" 
                        HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
                    <SortedAscendingCellStyle BackColor="#FAFAE7" />
                    <SortedAscendingHeaderStyle BackColor="#DAC09E" />
                    <SortedDescendingCellStyle BackColor="#E1DB9C" />
                    <SortedDescendingHeaderStyle BackColor="#C2A47B" />
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource4" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:ERPConnStr %>" 
                    ProviderName="<%$ ConnectionStrings:ERPConnStr.ProviderName %>" 
                    SelectCommand="SELECT * FROM [tbpart] ORDER BY [PartID]">
                </asp:SqlDataSource>
            </ContentTemplate>
        </asp:UpdatePanel>
        <br />
        <asp:Button ID="OKButton" runat="server" Text="OK" />
    </asp:Panel>
</asp:Content>
