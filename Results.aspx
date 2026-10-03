<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Results.aspx.cs" Inherits="TechnoPlanet.Results" %>

<asp:Content ID="PageStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">

    <link href="<%= ResolveUrl("~/content/results.css") %>"
        rel="stylesheet" />

</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <section class="results-section">

        <div class="results-heading">
            <span class="section-badge">TECHNOPLANET 2026</span>

            <h1>Event Results</h1>

            <p>
                Discover the winners and achievements
                of TechnoPlanet events.
           
            </p>
        </div>

        <div class="results-filter">

            <label for="ddlEvents">Select Event</label>

            <asp:DropDownList
                ID="ddlEvents"
                runat="server"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlEvents_SelectedIndexChanged">
            </asp:DropDownList>

        </div>

        <asp:Panel ID="pnlNoResults" runat="server" Visible="false">

            <div class="no-results">
                <i class="fa-solid fa-trophy"></i>

                <h3>No Results Published Yet</h3>

                <p>
                    Results for this event will be displayed
                    once they are officially published.
               
                </p>
            </div>

        </asp:Panel>

        <asp:GridView
            ID="gvResults"
            runat="server"
            AutoGenerateColumns="false"
            CssClass="results-table"
            GridLines="None"
            EmptyDataText="No results available.">

            <Columns>

                <asp:BoundField
                    DataField="Position"
                    HeaderText="Rank" />

                <asp:BoundField
                    DataField="ParticipantName"
                    HeaderText="Participant / Team" />

                <asp:BoundField
                    DataField="AwardTitle"
                    HeaderText="Award" />

                <asp:BoundField
                    DataField="Remarks"
                    HeaderText="Remarks" />

            </Columns>

        </asp:GridView>

    </section>

</asp:Content>
