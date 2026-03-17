
<%@ Page Title="UserTicket" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>User Ticket Details</h2>

    <p>Select a user to view their ticket history (last 6 months).</p>

    <!-- Dropdown -->
    <asp:DropDownList
        ID="ddlUser"
        runat="server"
        DataSourceID="SqlDataSourceUsers"
        DataTextField="FULL_NAME"
        DataValueField="USER_ID"
        AutoPostBack="True">
    </asp:DropDownList>

    <br /><br />

    <!-- Grid -->
    <asp:GridView 
        ID="GridView1" 
        runat="server" 
        AutoGenerateColumns="True"
        DataSourceID="SqlDataSourceTickets">
    </asp:GridView>

    <!-- Users DataSource -->
    <asp:SqlDataSource 
        ID="SqlDataSourceUsers" 
        runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="System.Data.OracleClient"
        SelectCommand="SELECT USER_ID, FULL_NAME FROM USER1">
    </asp:SqlDataSource>

    <!-- Tickets DataSource -->
    <asp:SqlDataSource 
        ID="SqlDataSourceTickets" 
        runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="System.Data.OracleClient"
        SelectCommand="
            SELECT 
                u.USER_ID,
                u.FULL_NAME,
                t.TICKET_ID,
                t.SEAT_NUMBER,
                t.TICKET_STATUS
            FROM USER1 u
            JOIN BOOKING b ON u.USER_ID = b.USER_ID
            JOIN TICKET t ON b.BOOKING_ID = t.BOOKING_ID
            WHERE u.USER_ID = :USER_ID
        ">

        <SelectParameters>
            <asp:ControlParameter 
                Name="USER_ID" 
                ControlID="ddlUser" 
                PropertyName="SelectedValue" />
        </SelectParameters>

    </asp:SqlDataSource>

</asp:Content>
