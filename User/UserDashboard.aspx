<%@ Page Title="Dashboard"
    Language="C#"
    MasterPageFile="~/User/Participant.Master"
    AutoEventWireup="true"
    CodeBehind="UserDashboard.aspx.cs"
    Inherits="TechnoPlanet.User.UserDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Dashboard | TechnoPlanet
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    Dashboard
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageStyles" runat="server">
    <link href="<%= ResolveUrl("~/content/user-dashboard.css") %>" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-page">

        <!-- Welcome Banner -->
        <section class="welcome-banner">

            <div class="welcome-text">
                <p>Welcome back,</p>

                <h1>
                    <asp:Label ID="lblWelcomeName" runat="server"
                        Text="Participant" />
                    !
                </h1>

                <p>
                    Ready to explore, participate, and make your mark?
                </p>
            </div>

            <div class="welcome-icon">
                <i class="fa-solid fa-graduation-cap"></i>
            </div>

        </section>

        <!-- Statistics -->
        <section class="dashboard-stats">

            <div class="stat-card">
                <div class="stat-icon green">
                    <i class="fa-solid fa-clipboard-check"></i>
                </div>

                <div>
                    <p>My Registrations</p>
                    <h2>
                        <asp:Label ID="lblTotalRegistrations"
                            runat="server" Text="0" />
                    </h2>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon blue">
                    <i class="fa-solid fa-calendar-days"></i>
                </div>

                <div>
                    <p>Upcoming Events</p>
                    <h2>
                        <asp:Label ID="lblUpcomingEvents"
                            runat="server" Text="0" />
                    </h2>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon orange">
                    <i class="fa-solid fa-users"></i>
                </div>

                <div>
                    <p>Teams Joined</p>
                    <h2>
                        <asp:Label ID="lblTeamsJoined"
                            runat="server" Text="0" />
                    </h2>
                </div>
            </div>

        </section>

        <!-- Quick Actions -->
        <section class="dashboard-section">

            <div class="section-heading">
                <h2>Quick Actions</h2>
                <p>Everything you need, just one click away.</p>
            </div>

            <div class="quick-actions">

                <a href="ParticipantEvents.aspx" class="action-card">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <div>
                        <h3>Explore Events</h3>
                        <p>Discover events and register.</p>
                    </div>
                    <i class="fa-solid fa-arrow-right action-arrow"></i>
                </a>

                <a href="ParticipantRegistrations.aspx" class="action-card">
                    <i class="fa-solid fa-ticket"></i>
                    <div>
                        <h3>My Registrations</h3>
                        <p>View your registered events.</p>
                    </div>
                    <i class="fa-solid fa-arrow-right action-arrow"></i>
                </a>

                <a href="ParticipantTeams.aspx" class="action-card">
                    <i class="fa-solid fa-people-group"></i>
                    <div>
                        <h3>Team Management</h3>
                        <p>View your team and members.</p>
                    </div>
                    <i class="fa-solid fa-arrow-right action-arrow"></i>
                </a>

            </div>

        </section>

        <!-- Upcoming Events -->
        <section class="dashboard-section">

            <div class="section-heading">
                <h2>Upcoming Events</h2>
                <a href="ParticipantEvents.aspx">View All →</a>
            </div>

            <asp:Panel ID="pnlNoUpcomingEvents" runat="server"
                CssClass="empty-state">

                <i class="fa-regular fa-calendar-xmark"></i>

                <h3>No upcoming events</h3>

                <p>Explore available events and find something exciting.</p>

                <a href="ParticipantEvents.aspx" class="explore-btn">
                    Browse Events
                </a>

            </asp:Panel>

        </section>

    </div>

</asp:Content>