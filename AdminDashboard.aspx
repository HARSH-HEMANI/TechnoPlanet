<%@ Page Title="Admin Dashboard"
    Language="C#"
    MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminDashboard.aspx.cs"
    Inherits="TechnoPlanet.AdminDashboard" %>

<asp:Content ID="TitleContent"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Admin Dashboard
</asp:Content>

<asp:Content ID="HeaderContent"
    ContentPlaceHolderID="HeaderTitle"
    runat="server">
    Dashboard
</asp:Content>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <section class="dashboard-page">

        <div class="dashboard-heading">
            <h1>Admin Dashboard</h1>
            <p>Welcome to the TechnoPlanet 2026 administration panel.</p>
        </div>

        <!-- Statistics Cards -->
        <div class="dashboard-stats">

            <div class="stat-card">
                <div class="stat-icon participants-icon">
                    <i class="fa-solid fa-users"></i>
                </div>
                <div>
                    <span>Total Participants</span>
                    <h2>
                        <asp:Label ID="lblTotalParticipants" runat="server" Text="0" />
                    </h2>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon events-icon">
                    <i class="fa-solid fa-calendar-days"></i>
                </div>
                <div>
                    <span>Total Events</span>
                    <h2><asp:Label ID="lblTotalEvents" runat="server" Text="0" /></h2>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon registrations-icon">
                    <i class="fa-solid fa-clipboard-list"></i>
                </div>
                <div>
                    <span>Total Registrations</span>
                    <h2><asp:Label ID="lblTotalRegistrations" runat="server" Text="0" /></h2>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon teams-icon">
                    <i class="fa-solid fa-people-group"></i>
                </div>
                <div>
                    <span>Total Teams</span>
                    <h2><asp:Label ID="lblTotalTeams" runat="server" Text="0" /></h2>
                </div>
            </div>

        </div>

        <!-- Event Summary -->
        <div class="dashboard-panel">

            <div class="panel-heading">
                <div>
                    <h2>Event Registration Summary</h2>
                    <p>Overview of registrations across events</p>
                </div>

                <i class="fa-solid fa-chart-column"></i>
            </div>

            <div class="table-responsive">

                <asp:GridView
                    ID="gvEventSummary"
                    runat="server"
                    AutoGenerateColumns="false"
                    CssClass="admin-table"
                    GridLines="None"
                    EmptyDataText="No event registration data available.">

                    <columns>
                        <asp:BoundField
                            DataField="EventName"
                            HeaderText="Event" />

                        <asp:BoundField
                            DataField="RegistrationCount"
                            HeaderText="Registrations" />
                    </columns>

                </asp:GridView>

            </div>

        </div>

    </section>

</asp:Content>
