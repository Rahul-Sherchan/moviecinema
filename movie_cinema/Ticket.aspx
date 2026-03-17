<%@ Page Title="Ticket" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ticket.aspx.cs" Inherits="movie_cinema.Ticket" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %>.</h2>
        <h3>Your application description page.</h3>
        <p>Use this area to provide additional information.</p>

        <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1">
            <EditItemTemplate>
                TICKET_ID:
                <asp:Label ID="TICKET_IDLabel1" runat="server" Text='<%# Eval("TICKET_ID") %>' />
                <br />
                SEAT_NUMBER:
                <asp:TextBox ID="SEAT_NUMBERTextBox" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' />
                <br />
                TICKET_STATUS:
                <asp:TextBox ID="TICKET_STATUSTextBox" runat="server" Text='<%# Bind("TICKET_STATUS") %>' />
                <br />
                BOOKING_ID:
                <asp:TextBox ID="BOOKING_IDTextBox" runat="server" Text='<%# Bind("BOOKING_ID") %>' />
                <br />
                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </EditItemTemplate>
            <InsertItemTemplate>
                TICKET_ID:
                <asp:TextBox ID="TICKET_IDTextBox" runat="server" Text='<%# Bind("TICKET_ID") %>' />
                <br />
                SEAT_NUMBER:
                <asp:TextBox ID="SEAT_NUMBERTextBox" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' />
                <br />
                TICKET_STATUS:
                <asp:TextBox ID="TICKET_STATUSTextBox" runat="server" Text='<%# Bind("TICKET_STATUS") %>' />
                <br />
                BOOKING_ID:
                <asp:TextBox ID="BOOKING_IDTextBox" runat="server" Text='<%# Bind("BOOKING_ID") %>' />
                <br />
                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </InsertItemTemplate>
            <ItemTemplate>
                TICKET_ID:
                <asp:Label ID="TICKET_IDLabel" runat="server" Text='<%# Eval("TICKET_ID") %>' />
                <br />
                SEAT_NUMBER:
                <asp:Label ID="SEAT_NUMBERLabel" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' />
                <br />
                TICKET_STATUS:
                <asp:Label ID="TICKET_STATUSLabel" runat="server" Text='<%# Bind("TICKET_STATUS") %>' />
                <br />
                BOOKING_ID:
                <asp:Label ID="BOOKING_IDLabel" runat="server" Text='<%# Bind("BOOKING_ID") %>' />
                <br />
                <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" />
                &nbsp;<asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
            </ItemTemplate>
    </asp:FormView>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="TICKET_ID" HeaderText="TICKET_ID" ReadOnly="True" SortExpression="TICKET_ID" />
                <asp:BoundField DataField="SEAT_NUMBER" HeaderText="SEAT_NUMBER" SortExpression="SEAT_NUMBER" />
                <asp:BoundField DataField="TICKET_STATUS" HeaderText="TICKET_STATUS" SortExpression="TICKET_STATUS" />
                <asp:BoundField DataField="BOOKING_ID" HeaderText="BOOKING_ID" SortExpression="BOOKING_ID" />
            </Columns>
    </asp:GridView>


    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKET_ID&quot; = :TICKET_ID" InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKET_ID&quot;, &quot;SEAT_NUMBER&quot;, &quot;TICKET_STATUS&quot;, &quot;BOOKING_ID&quot;) VALUES (:TICKET_ID, :SEAT_NUMBER, :TICKET_STATUS, :BOOKING_ID)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;TICKET&quot;" UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;SEAT_NUMBER&quot; = :SEAT_NUMBER, &quot;TICKET_STATUS&quot; = :TICKET_STATUS, &quot;BOOKING_ID&quot; = :BOOKING_ID WHERE &quot;TICKET_ID&quot; = :TICKET_ID">
        <DeleteParameters>
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
            <asp:Parameter Name="SEAT_NUMBER" Type="String" />
            <asp:Parameter Name="TICKET_STATUS" Type="String" />
            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SEAT_NUMBER" Type="String" />
            <asp:Parameter Name="TICKET_STATUS" Type="String" />
            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>


    </main>
</asp:Content>
