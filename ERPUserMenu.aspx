<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="ERPUserMenu.aspx.vb" Inherits="ERP.ERPUserMenu" %>
<%@ Register assembly="DevExpress.Web.ASPxTreeList.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web.ASPxTreeList" tagprefix="dx" %>
<%@ Register assembly="DevExpress.Web.ASPxEditors.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web.ASPxEditors" tagprefix="dx" %>
<%@ Register assembly="DevExpress.Web.ASPxGridView.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web.ASPxGridView" tagprefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style type="text/css">
        .style1
        {
            width: 63%;
        }
    </style>
    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <table style="border-style: none; width: 98%; height: 100%;">
    <tr>
        <td align="left" valign="top" width="40%" height="100%">
        <div style="overflow: auto; width: auto; height: 550px">
            <dx:ASPxTreeList ID="xtlUserMenu" runat="server" AutoGenerateColumns="False" 
                DataSourceID="sdsUserMenu" EnableTheming="True" KeyFieldName="id_submenu" 
                ParentFieldName="id_menu" PreviewFieldName="nm_menu" Theme="BlackGlass" 
                Width="100%">
                <Columns>
                    <dx:TreeListTextColumn FieldName="id_menu" Visible="False" VisibleIndex="0">
                    </dx:TreeListTextColumn>
                    <dx:TreeListTextColumn FieldName="id_submenu" Visible="False" VisibleIndex="1">
                    </dx:TreeListTextColumn>
                    <dx:TreeListTextColumn Caption="Menu" FieldName="nm_menu" VisibleIndex="2">
                    </dx:TreeListTextColumn>
                    <dx:TreeListTextColumn FieldName="fl_prog" Visible="False" VisibleIndex="3">
                    </dx:TreeListTextColumn>
                </Columns>
                <SettingsBehavior AllowFocusedNode="True" 
                    ProcessFocusedNodeChangedOnServer="True" />
                <ClientSideEvents EndCallback="function(s, e) {
	if (s.cpProgGridRefresh) {
       delete s.cpProgGridRefresh;
       ProgGrid.Refresh();
    }
}" />
            </dx:ASPxTreeList>
            <asp:SqlDataSource ID="sdsUserMenu" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ERPConnStr %>" 
                ProviderName="<%$ ConnectionStrings:ERPConnStr.ProviderName %>" 
                SelectCommand="select a.id_tbmenu, id_menu, id_submenu, nm_menu, fl_prog from tbusermenu a
                               join tbmenu b on a.id_tbmenu = b.id_tbmenu
                               where a.id_user = ? and b.fl_prog = 0 order by a.id_tbmenu, sortkey">
                <SelectParameters>
                    <asp:SessionParameter DefaultValue="" Name="?" SessionField="spvUser" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>
        </td>
        <td align="left" valign="top" width="60%" height="100%">
            <dx:ASPxGridView ID="xgvProg" runat="server" AutoGenerateColumns="False" 
                DataSourceID="sdsProg" EnableTheming="True" 
                Theme="BlackGlass" ClientInstanceName="ProgGrid" EnableRowsCache="False" 
                KeyFieldName="Nm_Program" Width="100%">
                <Columns>
                    <dx:GridViewDataTextColumn FieldName="Nm_Menu" 
                        VisibleIndex="0" Visible="False">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="Nm_Program" VisibleIndex="1" 
                        Visible="False">
                    </dx:GridViewDataTextColumn>
                    <dx:GridViewDataTextColumn FieldName="folder_mn" 
                        VisibleIndex="2" Visible="False">
                    </dx:GridViewDataTextColumn>

                    <dx:GridViewDataTextColumn VisibleIndex="3" Caption="Application">
                        <DataItemTemplate>
                            <a id="clickElement" target="_blank" href=<%#GetRowValue(Container)%>>
                            <%#Eval("Nm_Menu").ToString()%></a>
                        </DataItemTemplate>
                    </dx:GridViewDataTextColumn>

                </Columns>
                <SettingsPager AlwaysShowPager="True" PageSize="20">
                </SettingsPager>
                <Border BorderWidth="0px" />
            </dx:ASPxGridView>
            <asp:SqlDataSource ID="sdsProg" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ERPConnStr %>" 
                ProviderName="<%$ ConnectionStrings:ERPConnStr.ProviderName %>" 
                SelectCommand="select b.Nm_Menu, c.Nm_Program, c.folder_mn 
from tbusermenu a 
join tbmenu b on a.id_Tbmenu = b.id_Tbmenu
join tbprog c on b.id_submenu = c.id_submenu 
where a.Id_User = ? and b.id_menu = ? and b.fl_prog = 1 order by SortKey">
                <SelectParameters>
                    <asp:SessionParameter Name="?" SessionField="spvUser" />
                    <asp:SessionParameter Name="?" SessionField="menuID" />
                </SelectParameters>
            </asp:SqlDataSource>
        </td>
    </tr>
</table>
</asp:Content>
