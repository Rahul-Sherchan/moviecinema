<%@ Page Title="Theatre" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Theatre.aspx.cs" Inherits="movie_cinema.Theatre" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %>.</h2>
        <h3>Your application description page.</h3>
        <p>Use this area to provide additional information.</p>
        <asp:FormView ID="FormView1" runat="server" DataKeyNames="THEATRE_ID" DataSourceID="SqlDataSource1">
            <EditItemTemplate>
                THEATRE_ID:
                <asp:Label ID="THEATRE_IDLabel1" runat="server" Text='<%# Eval("THEATRE_ID") %>' />
                <br />
                THEATRE_NAME:
                <asp:TextBox ID="THEATRE_NAMETextBox" runat="server" Text='<%# Bind("THEATRE_NAME") %>' />
                <br />
                CITY:
                <asp:TextBox ID="CITYTextBox" runat="server" Text='<%# Bind("CITY") %>' />
                <br />
                ADDRESS:
                <asp:TextBox ID="ADDRESSTextBox" runat="server" Text='<%# Bind("ADDRESS") %>' />
                <br />
                CONTACT_NUMBER:
                <asp:TextBox ID="CONTACT_NUMBERTextBox" runat="server" Text='<%# Bind("CONTACT_NUMBER") %>' />
                <br />
                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </EditItemTemplate>
            <InsertItemTemplate>
                THEATRE_ID:
                <asp:TextBox ID="THEATRE_IDTextBox" runat="server" Text='<%# Bind("THEATRE_ID") %>' />
                <br />
                THEATRE_NAME:
                <asp:TextBox ID="THEATRE_NAMETextBox" runat="server" Text='<%# Bind("THEATRE_NAME") %>' />
                <br />
                CITY:
                <asp:TextBox ID="CITYTextBox" runat="server" Text='<%# Bind("CITY") %>' />
                <br />
                ADDRESS:
                <asp:TextBox ID="ADDRESSTextBox" runat="server" Text='<%# Bind("ADDRESS") %>' />
                <br />
                CONTACT_NUMBER:
                <asp:TextBox ID="CONTACT_NUMBERTextBox" runat="server" Text='<%# Bind("CONTACT_NUMBER") %>' />
                <br />
                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </InsertItemTemplate>
            <ItemTemplate>
                THEATRE_ID:
                <asp:Label ID="THEATRE_IDLabel" runat="server" Text='<%# Eval("THEATRE_ID") %>' />
                <br />
                THEATRE_NAME:
                <asp:Label ID="THEATRE_NAMELabel" runat="server" Text='<%# Bind("THEATRE_NAME") %>' />
                <br />
                CITY:
                <asp:Label ID="CITYLabel" runat="server" Text='<%# Bind("CITY") %>' />
                <br />
                ADDRESS:
                <asp:Label ID="ADDRESSLabel" runat="server" Text='<%# Bind("ADDRESS") %>' />
                <br />
                CONTACT_NUMBER:
                <asp:Label ID="CONTACT_NUMBERLabel" runat="server" Text='<%# Bind("CONTACT_NUMBER") %>' />
                <br />
                <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Edit" />
                &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Delete" />
                &nbsp;<asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
            </ItemTemplate>
    </asp:FormView>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="THEATRE_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="THEATRE_ID" HeaderText="THEATRE_ID" ReadOnly="True" SortExpression="THEATRE_ID" />
                <asp:BoundField DataField="THEATRE_NAME" HeaderText="THEATRE_NAME" SortExpression="THEATRE_NAME" />
                <asp:BoundField DataField="CITY" HeaderText="CITY" SortExpression="CITY" />
                <asp:BoundField DataField="ADDRESS" HeaderText="ADDRESS" SortExpression="ADDRESS" />
                <asp:BoundField DataField="CONTACT_NUMBER" HeaderText="CONTACT_NUMBER" SortExpression="CONTACT_NUMBER" />
            </Columns>
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;THEATRE&quot; WHERE &quot;THEATRE_ID&quot; = :THEATRE_ID" InsertCommand="INSERT INTO &quot;THEATRE&quot; (&quot;THEATRE_ID&quot;, &quot;THEATRE_NAME&quot;, &quot;CITY&quot;, &quot;ADDRESS&quot;, &quot;CONTACT_NUMBER&quot;) VALUES (:THEATRE_ID, :THEATRE_NAME, :CITY, :ADDRESS, :CONTACT_NUMBER)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;THEATRE&quot;" UpdateCommand="UPDATE &quot;THEATRE&quot; SET &quot;THEATRE_NAME&quot; = :THEATRE_NAME, &quot;CITY&quot; = :CITY, &quot;ADDRESS&quot; = :ADDRESS, &quot;CONTACT_NUMBER&quot; = :CONTACT_NUMBER WHERE &quot;THEATRE_ID&quot; = :THEATRE_ID">
        <DeleteParameters>
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
            <asp:Parameter Name="THEATRE_NAME" Type="String" />
            <asp:Parameter Name="CITY" Type="String" />
            <asp:Parameter Name="ADDRESS" Type="String" />
            <asp:Parameter Name="CONTACT_NUMBER" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="THEATRE_NAME" Type="String" />
            <asp:Parameter Name="CITY" Type="String" />
            <asp:Parameter Name="ADDRESS" Type="String" />
            <asp:Parameter Name="CONTACT_NUMBER" Type="String" />
            <asp:Parameter Name="THEATRE_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>
    </main>
</asp:Content>
