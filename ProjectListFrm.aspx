<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="ProjectListFrm.aspx.vb" Inherits="ProjectList.ProjectListFrm" %>

<%@ Register assembly="DevExpress.Web.ASPxGridView.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web.ASPxGridView" tagprefix="dx" %>
<%@ Register assembly="DevExpress.Web.ASPxEditors.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web.ASPxEditors" tagprefix="dx" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" 
            DataSourceID="sdsProjectList" KeyFieldName="idx" Width="100%" 
            Theme="Glass">
            <ClientSideEvents EndCallback="function(s, e) {
	if (s.cpAccountExist) {
       delete s.cpAccountExist;
       alert(&quot;Sort Id Sudah Ada!&quot;);
    }
}" />
            <Columns>
                <dx:GridViewCommandColumn ButtonType="Button" Caption="Commands" 
                    VisibleIndex="0" Width="13%">
                    <EditButton Visible="True">
                    </EditButton>
                    <NewButton Visible="True">
                    </NewButton>
                    <DeleteButton Visible="True">
                    </DeleteButton>
                    <ClearFilterButton Visible="True">
                    </ClearFilterButton>
                    <HeaderStyle HorizontalAlign="Center" />
                </dx:GridViewCommandColumn>
                <dx:GridViewDataTextColumn Caption="Idx" FieldName="idx" ReadOnly="True" 
                    VisibleIndex="1">
                    <EditFormSettings Visible="False" />
                    <HeaderStyle HorizontalAlign="Center" />
                    <CellStyle HorizontalAlign="Center">
                    </CellStyle>
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataSpinEditColumn Caption="Sort Id" FieldName="sortid" 
                    VisibleIndex="2">
                    <PropertiesSpinEdit DisplayFormatString="g">
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="Sort Id Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesSpinEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                    <CellStyle HorizontalAlign="Center">
                    </CellStyle>
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataDateColumn Caption="Tanggal" FieldName="tanggal" 
                    VisibleIndex="3">
                    <PropertiesDateEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="Tanggal Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesDateEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                    <CellStyle HorizontalAlign="Center">
                    </CellStyle>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn Caption="Project" FieldName="project" 
                    VisibleIndex="4">
                    <PropertiesTextEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="Project Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesTextEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="User" FieldName="user" VisibleIndex="5">
                    <PropertiesTextEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="User Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesTextEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataDateColumn Caption="Target" FieldName="target" VisibleIndex="6">
                    <PropertiesDateEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="Target Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesDateEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                    <CellStyle HorizontalAlign="Center">
                    </CellStyle>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn Caption="Start" FieldName="start" VisibleIndex="7">
                    <PropertiesDateEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="Start Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesDateEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                    <CellStyle HorizontalAlign="Center">
                    </CellStyle>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn Caption="End" FieldName="end" VisibleIndex="8">
                    <PropertiesDateEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="End Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesDateEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                    <CellStyle HorizontalAlign="Center">
                    </CellStyle>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn Caption="Implemented" FieldName="implemented" 
                    VisibleIndex="9">
                    <PropertiesDateEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="Implemented Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesDateEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                    <CellStyle HorizontalAlign="Center">
                    </CellStyle>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataDateColumn Caption="Review" FieldName="review" 
                    VisibleIndex="10">
                    <PropertiesDateEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="Review Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesDateEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                    <CellStyle HorizontalAlign="Center">
                    </CellStyle>
                </dx:GridViewDataDateColumn>
                <dx:GridViewDataTextColumn Caption="PIC" FieldName="pic" VisibleIndex="11">
                    <PropertiesTextEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="PIC Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesTextEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="Status" FieldName="status" 
                    VisibleIndex="12">
                    <PropertiesTextEdit>
                        <ValidationSettings>
                            <RequiredField ErrorText="Status Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesTextEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn Caption="Module" FieldName="module" 
                    VisibleIndex="13">
                    <PropertiesTextEdit>
                        <ValidationSettings SetFocusOnError="True">
                            <RequiredField ErrorText="Module Tidak Boleh Kosong!" IsRequired="True" />
                        </ValidationSettings>
                    </PropertiesTextEdit>
                    <HeaderStyle HorizontalAlign="Center" />
                </dx:GridViewDataTextColumn>
            </Columns>
            <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" 
                AllowSelectSingleRowOnly="True" />
            <SettingsEditing Mode="PopupEditForm" />
            <Settings ShowFilterRow="True" />
            <SettingsText ConfirmDelete="Hapus Data" />
            <SettingsPopup>
                <EditForm HorizontalAlign="WindowCenter" Modal="True" Width="900px" />
            </SettingsPopup>
        </dx:ASPxGridView>
        <asp:SqlDataSource ID="sdsProjectList" runat="server" 
            ConflictDetection="CompareAllValues" 
            ConnectionString="<%$ ConnectionStrings:ProjectList_access %>" 
            DeleteCommand="DELETE FROM [tbprojectlist] WHERE [idx] = ?" 
            InsertCommand="INSERT INTO [tbprojectlist] ([sortid], [tanggal], [project], [user], [target], [start], [end], [implemented], [review], [pic], [status], [module]) 
                           VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)" 
            OldValuesParameterFormatString="original_{0}" 
            ProviderName="<%$ ConnectionStrings:ProjectList_access.ProviderName %>" 
            SelectCommand="SELECT * FROM [tbprojectlist] ORDER BY [idx]" 
            UpdateCommand="UPDATE [tbprojectlist] SET [sortid] = ?, 
                           [tanggal] = ?, 
                           [project] = ?, 
                           [user] = ?, 
                           [target] = ?, 
                           [start] = ?, 
                           [end] = ?, 
                           [implemented] = ?, 
                           [review] = ?, 
                           [pic] = ?, 
                           [status] = ?, 
                           [module] = ? 
                           WHERE [idx] = ?">
            <DeleteParameters>
                <asp:Parameter Name="original_idx" Type="Int32" />
                <asp:Parameter Name="original_sortid" Type="Int32" />
                <asp:Parameter Name="original_sortid" Type="Int32" />
                <asp:Parameter Name="original_tanggal" Type="DateTime" />
                <asp:Parameter Name="original_tanggal" Type="DateTime" />
                <asp:Parameter Name="original_project" Type="String" />
                <asp:Parameter Name="original_project" Type="String" />
                <asp:Parameter Name="original_user" Type="String" />
                <asp:Parameter Name="original_user" Type="String" />
                <asp:Parameter Name="original_target" Type="DateTime" />
                <asp:Parameter Name="original_target" Type="DateTime" />
                <asp:Parameter Name="original_start" Type="DateTime" />
                <asp:Parameter Name="original_start" Type="DateTime" />
                <asp:Parameter Name="original_end" Type="DateTime" />
                <asp:Parameter Name="original_end" Type="DateTime" />
                <asp:Parameter Name="original_implemented" Type="DateTime" />
                <asp:Parameter Name="original_implemented" Type="DateTime" />
                <asp:Parameter Name="original_review" Type="DateTime" />
                <asp:Parameter Name="original_review" Type="DateTime" />
                <asp:Parameter Name="original_pic" Type="String" />
                <asp:Parameter Name="original_pic" Type="String" />
                <asp:Parameter Name="original_status" Type="String" />
                <asp:Parameter Name="original_status" Type="String" />
                <asp:Parameter Name="original_module" Type="String" />
                <asp:Parameter Name="original_module" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="sortid" Type="Int32" />
                <asp:Parameter Name="tanggal" Type="DateTime" />
                <asp:Parameter Name="project" Type="String" />
                <asp:Parameter Name="user" Type="String" />
                <asp:Parameter Name="target" Type="DateTime" />
                <asp:Parameter Name="start" Type="DateTime" />
                <asp:Parameter Name="end" Type="DateTime" />
                <asp:Parameter Name="implemented" Type="DateTime" />
                <asp:Parameter Name="review" Type="DateTime" />
                <asp:Parameter Name="pic" Type="String" />
                <asp:Parameter Name="status" Type="String" />
                <asp:Parameter Name="module" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="sortid" Type="Int32" />
                <asp:Parameter Name="tanggal" Type="DateTime" />
                <asp:Parameter Name="project" Type="String" />
                <asp:Parameter Name="user" Type="String" />
                <asp:Parameter Name="target" Type="DateTime" />
                <asp:Parameter Name="start" Type="DateTime" />
                <asp:Parameter Name="end" Type="DateTime" />
                <asp:Parameter Name="implemented" Type="DateTime" />
                <asp:Parameter Name="review" Type="DateTime" />
                <asp:Parameter Name="pic" Type="String" />
                <asp:Parameter Name="status" Type="String" />
                <asp:Parameter Name="module" Type="String" />
                <asp:Parameter Name="original_idx" Type="Int32" />
                <asp:Parameter Name="original_sortid" Type="Int32" />
                <asp:Parameter Name="original_sortid" Type="Int32" />
                <asp:Parameter Name="original_tanggal" Type="DateTime" />
                <asp:Parameter Name="original_tanggal" Type="DateTime" />
                <asp:Parameter Name="original_project" Type="String" />
                <asp:Parameter Name="original_project" Type="String" />
                <asp:Parameter Name="original_user" Type="String" />
                <asp:Parameter Name="original_user" Type="String" />
                <asp:Parameter Name="original_target" Type="DateTime" />
                <asp:Parameter Name="original_target" Type="DateTime" />
                <asp:Parameter Name="original_start" Type="DateTime" />
                <asp:Parameter Name="original_start" Type="DateTime" />
                <asp:Parameter Name="original_end" Type="DateTime" />
                <asp:Parameter Name="original_end" Type="DateTime" />
                <asp:Parameter Name="original_implemented" Type="DateTime" />
                <asp:Parameter Name="original_implemented" Type="DateTime" />
                <asp:Parameter Name="original_review" Type="DateTime" />
                <asp:Parameter Name="original_review" Type="DateTime" />
                <asp:Parameter Name="original_pic" Type="String" />
                <asp:Parameter Name="original_pic" Type="String" />
                <asp:Parameter Name="original_status" Type="String" />
                <asp:Parameter Name="original_status" Type="String" />
                <asp:Parameter Name="original_module" Type="String" />
                <asp:Parameter Name="original_module" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
    
    </div>
    </form>
</body>
</html>
