
<%@ Page Title="TheatreCityHallMovie" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Theatre, City, Hall and Movie Details</h2>

    <p>This page displays theatre name, city, hall, and movies being shown.</p>

    <br />

    <!-- GridView -->
    <asp:GridView 
        ID="GridView1" 
        runat="server" 
        AutoGenerateColumns="True"
        DataSourceID="SqlDataSource1"
        BorderWidth="1">
    </asp:GridView>

    <br />

    <!-- Data Source -->
    <asp:SqlDataSource 
        ID="SqlDataSource1" 
        runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="System.Data.OracleClient"
        SelectCommand="
            SELECT 
                t.THEATRE_NAME,
                t.CITY,
                h.HALL_NAME,
                m.TITLE AS MOVIE_NAME
            FROM THEATRE t
            JOIN HALL h ON t.THEATRE_ID = h.THEATRE_ID
            JOIN SHOWTIME s ON h.HALL_ID = s.HALL_ID
            JOIN MOVIE m ON s.MOVIE_ID = m.MOVIE_ID
        ">
    </asp:SqlDataSource>

</asp:Content>
