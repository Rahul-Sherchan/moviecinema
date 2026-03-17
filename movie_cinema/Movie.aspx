<%@ Page Title="Movie" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Movie.aspx.cs" Inherits="movie_cinema.Movie" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %>.</h2>
        <h3>Your application description page.</h3>
        <p>Use this area to provide additional information.</p>
        <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1">
            <EditItemTemplate>
                MOVIE_ID:
                <asp:Label ID="MOVIE_IDLabel1" runat="server" Text='<%# Eval("MOVIE_ID") %>' />
                <br />
                TITLE:
                <asp:TextBox ID="TITLETextBox" runat="server" Text='<%# Bind("TITLE") %>' />
                <br />
                DURATION:
                <asp:TextBox ID="DURATIONTextBox" runat="server" Text='<%# Bind("DURATION") %>' />
                <br />
                LANGUAGE:
                <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' />
                <br />
                GENRE:
                <asp:TextBox ID="GENRETextBox" runat="server" Text='<%# Bind("GENRE") %>' />
                <br />
                RELEASE_DATE:
                <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE") %>' />
                <br />
                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" />
                &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </EditItemTemplate>
            <InsertItemTemplate>
                MOVIE_ID:
                <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' />
                <br />
                TITLE:
                <asp:TextBox ID="TITLETextBox" runat="server" Text='<%# Bind("TITLE") %>' />
                <br />
                DURATION:
                <asp:TextBox ID="DURATIONTextBox" runat="server" Text='<%# Bind("DURATION") %>' />
                <br />
                LANGUAGE:
                <asp:TextBox ID="LANGUAGETextBox" runat="server" Text='<%# Bind("LANGUAGE") %>' />
                <br />
                GENRE:
                <asp:TextBox ID="GENRETextBox" runat="server" Text='<%# Bind("GENRE") %>' />
                <br />
                RELEASE_DATE:
                <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE") %>' />
                <br />
                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </InsertItemTemplate>
            <ItemTemplate>
                MOVIE_ID:
                <asp:Label ID="MOVIE_IDLabel" runat="server" Text='<%# Eval("MOVIE_ID") %>' />
                <br />
                TITLE:
                <asp:Label ID="TITLELabel" runat="server" Text='<%# Bind("TITLE") %>' />
                <br />
                DURATION:
                <asp:Label ID="DURATIONLabel" runat="server" Text='<%# Bind("DURATION") %>' />
                <br />
                LANGUAGE:
                <asp:Label ID="LANGUAGELabel" runat="server" Text='<%# Bind("LANGUAGE") %>' />
                <br />
                GENRE:
                <asp:Label ID="GENRELabel" runat="server" Text='<%# Bind("GENRE") %>' />
                <br />
                RELEASE_DATE:
                <asp:Label ID="RELEASE_DATELabel" runat="server" Text='<%# Bind("RELEASE_DATE") %>' />
                &nbsp;<asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="New" />
            </ItemTemplate>
    </asp:FormView>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="MOVIE_ID" HeaderText="MOVIE_ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                <asp:BoundField DataField="TITLE" HeaderText="TITLE" SortExpression="TITLE" />
                <asp:BoundField DataField="DURATION" HeaderText="DURATION" SortExpression="DURATION" />
                <asp:BoundField DataField="LANGUAGE" HeaderText="LANGUAGE" SortExpression="LANGUAGE" />
                <asp:BoundField DataField="GENRE" HeaderText="GENRE" SortExpression="GENRE" />
                <asp:BoundField DataField="RELEASE_DATE" HeaderText="RELEASE_DATE" SortExpression="RELEASE_DATE" />
            </Columns>
</asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID" InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIE_ID&quot;, &quot;TITLE&quot;, &quot;DURATION&quot;, &quot;LANGUAGE&quot;, &quot;GENRE&quot;, &quot;RELEASE_DATE&quot;) VALUES (:MOVIE_ID, :TITLE, :DURATION, :LANGUAGE, :GENRE, :RELEASE_DATE)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM &quot;MOVIE&quot;" UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;TITLE&quot; = :TITLE, &quot;DURATION&quot; = :DURATION, &quot;LANGUAGE&quot; = :LANGUAGE, &quot;GENRE&quot; = :GENRE, &quot;RELEASE_DATE&quot; = :RELEASE_DATE WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID">
        <DeleteParameters>
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
            <asp:Parameter Name="TITLE" Type="String" />
            <asp:Parameter Name="DURATION" Type="Decimal" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="GENRE" Type="String" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TITLE" Type="String" />
            <asp:Parameter Name="DURATION" Type="Decimal" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="GENRE" Type="String" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
        </UpdateParameters>
</asp:SqlDataSource>
    </main>
</asp:Content>
