<%@ Page Title="Showtime" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Showtime.aspx.cs" Inherits="movie_cinema.Showtime" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %>.</h2>
        <h3>Your application description page.</h3>
        <p>Use this area to provide additional information.</p>
        <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="SHOWTIME_ID" DataSourceID="SqlDataSource1">
            <EditItemTemplate>
                SHOWTIME_ID:
                <asp:Label ID="SHOWTIME_IDLabel1" runat="server" Text='<%# Eval("SHOWTIME_ID") %>' />
                <br />
                SHOW_DATE:
                <asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE") %>' />
                <br />
                SHOW_TIME:
                <asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' />
                <br />
                TICKET_PRICE:
                <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' />
                <br />
                IS_HOLIDAY:
                <asp:TextBox ID="IS_HOLIDAYTextBox" runat="server" Text='<%# Bind("IS_HOLIDAY") %>' />
                <br />
                MOVIE_ID:
                <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' />
                <br />
                HALL_ID:
                <asp:TextBox ID="HALL_IDTextBox" runat="server" Text='<%# Bind("HALL_ID") %>' />
                <br />
                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </EditItemTemplate>
            <InsertItemTemplate>
                SHOWTIME_ID:
                <asp:TextBox ID="SHOWTIME_IDTextBox" runat="server" Text='<%# Bind("SHOWTIME_ID") %>' />
                <br />
                SHOW_DATE:
                <asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE") %>' />
                <br />
                SHOW_TIME:
                <asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' />
                <br />
                TICKET_PRICE:
                <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' />
                <br />
                IS_HOLIDAY:
                <asp:TextBox ID="IS_HOLIDAYTextBox" runat="server" Text='<%# Bind("IS_HOLIDAY") %>' />
                <br />
                MOVIE_ID:
                <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' />
                <br />
                HALL_ID:
                <asp:TextBox ID="HALL_IDTextBox" runat="server" Text='<%# Bind("HALL_ID") %>' />
                <br />
                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </InsertItemTemplate>
            <ItemTemplate>
                SHOWTIME_ID:
                <asp:Label ID="SHOWTIME_IDLabel" runat="server" Text='<%# Eval("SHOWTIME_ID") %>' />
                <br />
                SHOW_DATE:
                <asp:Label ID="SHOW_DATELabel" runat="server" Text='<%# Bind("SHOW_DATE") %>' />
                <br />
                SHOW_TIME:
                <asp:Label ID="SHOW_TIMELabel" runat="server" Text='<%# Bind("SHOW_TIME") %>' />
                <br />
                TICKET_PRICE:
                <asp:Label ID="TICKET_PRICELabel" runat="server" Text='<%# Bind("TICKET_PRICE") %>' />
                <br />
                IS_HOLIDAY:
                <asp:Label ID="IS_HOLIDAYLabel" runat="server" Text='<%# Bind("IS_HOLIDAY") %>' />
                <br />
                MOVIE_ID:
                <asp:Label ID="MOVIE_IDLabel" runat="server" Text='<%# Bind("MOVIE_ID") %>' />
                <br />
                HALL_ID:
                <asp:Label ID="HALL_IDLabel" runat="server" Text='<%# Bind("HALL_ID") %>' />
                <br />
                <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" />
                &nbsp;<asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
            </ItemTemplate>
    </asp:FormView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;SHOWTIME&quot; WHERE &quot;SHOWTIME_ID&quot; = :SHOWTIME_ID" InsertCommand="INSERT INTO &quot;SHOWTIME&quot; (&quot;SHOWTIME_ID&quot;, &quot;SHOW_DATE&quot;, &quot;SHOW_TIME&quot;, &quot;TICKET_PRICE&quot;, &quot;IS_HOLIDAY&quot;, &quot;MOVIE_ID&quot;, &quot;HALL_ID&quot;) VALUES (:SHOWTIME_ID, :SHOW_DATE, :SHOW_TIME, :TICKET_PRICE, :IS_HOLIDAY, :MOVIE_ID, :HALL_ID)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;SHOWTIME&quot;" UpdateCommand="UPDATE &quot;SHOWTIME&quot; SET &quot;SHOW_DATE&quot; = :SHOW_DATE, &quot;SHOW_TIME&quot; = :SHOW_TIME, &quot;TICKET_PRICE&quot; = :TICKET_PRICE, &quot;IS_HOLIDAY&quot; = :IS_HOLIDAY, &quot;MOVIE_ID&quot; = :MOVIE_ID, &quot;HALL_ID&quot; = :HALL_ID WHERE &quot;SHOWTIME_ID&quot; = :SHOWTIME_ID">
            <DeleteParameters>
                <asp:Parameter Name="SHOWTIME_ID" Type="Decimal" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="SHOWTIME_ID" Type="Decimal" />
                <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
                <asp:Parameter Name="SHOW_TIME" Type="String" />
                <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
                <asp:Parameter Name="IS_HOLIDAY" Type="String" />
                <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                <asp:Parameter Name="HALL_ID" Type="Decimal" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
                <asp:Parameter Name="SHOW_TIME" Type="String" />
                <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
                <asp:Parameter Name="IS_HOLIDAY" Type="String" />
                <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                <asp:Parameter Name="HALL_ID" Type="Decimal" />
                <asp:Parameter Name="SHOWTIME_ID" Type="Decimal" />
            </UpdateParameters>
    </asp:SqlDataSource>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="SHOWTIME_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="SHOWTIME_ID" HeaderText="SHOWTIME_ID" ReadOnly="True" SortExpression="SHOWTIME_ID" />
                <asp:BoundField DataField="SHOW_DATE" HeaderText="SHOW_DATE" SortExpression="SHOW_DATE" />
                <asp:BoundField DataField="SHOW_TIME" HeaderText="SHOW_TIME" SortExpression="SHOW_TIME" />
                <asp:BoundField DataField="TICKET_PRICE" HeaderText="TICKET_PRICE" SortExpression="TICKET_PRICE" />
                <asp:BoundField DataField="IS_HOLIDAY" HeaderText="IS_HOLIDAY" SortExpression="IS_HOLIDAY" />
                <asp:BoundField DataField="MOVIE_ID" HeaderText="MOVIE_ID" SortExpression="MOVIE_ID" />
                <asp:BoundField DataField="HALL_ID" HeaderText="HALL_ID" SortExpression="HALL_ID" />
            </Columns>
    </asp:GridView>
    </main>
</asp:Content>
