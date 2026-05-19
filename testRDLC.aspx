<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="testRDLC.aspx.vb" Inherits="ERP.testRDLC" %>
<%@ Register assembly="DevExpress.Web.ASPxEditors.v12.1, Version=12.1.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" namespace="DevExpress.Web.ASPxEditors" tagprefix="dx" %>
<%@ Register assembly="CrystalDecisions.Web, Version=13.0.2000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" namespace="CrystalDecisions.Web" tagprefix="CR" %>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style type="text/css">
    .style2
    {
        width: 100%;
    }
        .style3
        {
            height: 31px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <table class="style2">
    <tr>
        <td>
            <table class="style2">
                <tr>
                    <td>
                        Periode</td>
                    <td>
                        <dx:ASPxDateEdit ID="fromdate" runat="server" EditFormat="Custom" 
                            EditFormatString="yyyy/MM/dd">
                        </dx:ASPxDateEdit>
                            </td>
                </tr>
                <tr>
                    <td class="style3">
                        Sampai</td>
                    <td class="style3">
                        <dx:ASPxDateEdit ID="todate" runat="server" EditFormat="Custom" 
                            EditFormatString="yyyy/MM/dd">
                        </dx:ASPxDateEdit>
                            </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td>
                            <br />
                        </td>
    </tr>
    <tr>
        <td>
                    <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" 
                        AutoDataBind="True" GroupTreeImagesFolderUrl="" HasRefreshButton="True" 
                        Height="940px" ReportSourceID="CrystalReportSource1" ToolbarImagesFolderUrl="" 
                        ToolPanelView="None" ToolPanelWidth="200px" Width="1411px" 
                        HasToggleGroupTreeButton="False" 
                HasToggleParameterPanelButton="False" />
                </td>
    </tr>
    <tr>
        <td>
                            <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
                                <report filename="DEV\Reports\OutsPurchReq.rpt">
                                    <DataSources>
                                        <CR:DataSourceRef DataSourceID="sdsoutpurc" TableName="spoutPurchReqRpt" />
                                    </DataSources>
                                    <Parameters>
                                        <CR:ControlParameter ControlID="fromdate" ConvertEmptyStringToNull="False" 
                                            DefaultValue="" Name="@FromDate" PropertyName="Value" ReportName="" />
                                        <CR:ControlParameter ControlID="todate" ConvertEmptyStringToNull="False" 
                                            DefaultValue="" Name="@ToDate" PropertyName="Value" ReportName="" />
                                    </Parameters>
                                </report>
                            </CR:CrystalReportSource>
                            </td>
    </tr>
    <tr>
        <td>
        <asp:SqlDataSource ID="sdsoutpurc" runat="server" 
            ConnectionString="<%$ ConnectionStrings:ERPConnStr %>" 
            ProviderName="<%$ ConnectionStrings:ERPConnStr.ProviderName %>" 
            SelectCommand="CALL spoutpurchreqrpt(?,?)">
            <SelectParameters>
                <asp:ControlParameter ControlID="fromdate" 
                    DefaultValue="" Name="@fromdate" PropertyName="Value" Type="Datetime" />
                <asp:ControlParameter ControlID="todate" 
                    DefaultValue="" Name="@todate" PropertyName="Value" Type="Datetime" />
            </SelectParameters>
        </asp:SqlDataSource>
                        </td>
    </tr>
    <tr>
        <td>
            &nbsp;</td>
    </tr>
</table>
</asp:Content>
