<%@ Page Title="Events"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Events.aspx.cs"
    Inherits="TechnoPlanet.Events" %>

<asp:Content ID="TitleContent"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Explore Events | TechnoPlanet
</asp:Content>


<asp:Content ID="PageStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">

    <link href="<%= ResolveUrl("~/content/events.css") %>"
        rel="stylesheet" />

</asp:Content>


<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <!-- EVENTS PAGE -->

    <section class="events-page">

        <!-- Page Heading -->
        <div class="events-header">

            <span class="events-badge">
                <i class="fa-solid fa-calendar-days"></i>
                TechnoPlanet 2026
            </span>

            <h1>Explore Events</h1>

            <p>
                Discover competitions, workshops, and innovation challenges.
            Find your passion and showcase your skills.
       
            </p>

        </div>

        <!-- Category Filter -->
        <div class="events-filter">

            <asp:LinkButton ID="btnAll"
                runat="server"
                CssClass="filter-btn active"
                CommandArgument="All"
                OnClick="FilterEvents_Click">
        All Events
            </asp:LinkButton>

            <asp:LinkButton ID="btnTechnical"
                runat="server"
                CssClass="filter-btn"
                CommandArgument="Technical"
                OnClick="FilterEvents_Click">
        Technical
            </asp:LinkButton>

            <asp:LinkButton ID="btnNonTechnical"
                runat="server"
                CssClass="filter-btn"
                CommandArgument="Non-Technical"
                OnClick="FilterEvents_Click">
        Non-Technical
            </asp:LinkButton>

        </div>

        <!-- Event cards will be added here in the next step -->
        <!-- Event Cards -->
        <div class="events-list" id="events-list">

            <!-- Event Card 1 -->
            <asp:Panel ID="pnlCodeStorm"
                runat="server"
                CssClass="event-card"
                data-category="Technical">

                <div class="event-image">
                    <img src="images/codestorm.jpg"
                        alt="CodeStorm Event" />
                    <span class="event-status">Upcoming</span>
                </div>

                <div class="event-content">

                    <span class="event-category">Technical</span>

                    <h3>CodeStorm 2026</h3>

                    <p class="event-description">
                        Test your programming skills through challenging
                coding problems and competitive rounds.
                    </p>

                    <div class="event-details">
                        <p>
                            <i class="fa-regular fa-calendar"></i>
                            September 15, 2026
                        </p>

                        <p>
                            <i class="fa-solid fa-location-dot"></i>
                            Computer Lab 1
                        </p>

                        <p>
                            <i class="fa-solid fa-trophy"></i>
                            Prize Pool: ₹10,000
                        </p>
                    </div>

                    <a href="#" class="event-btn">View Details
                <i class="fa-solid fa-arrow-right"></i>
                    </a>

                </div>
            </asp:Panel>


            <!-- Event Card 2 -->
            <asp:Panel ID="pnlInnovateTon"
                runat="server"
                CssClass="event-card"
                data-category="Technical">

                <div class="event-image">
                    <img src="images/innovateton.jpg"
                        alt="InnovateTon Event" />
                    <span class="event-status">Upcoming</span>
                </div>

                <div class="event-content">

                    <span class="event-category">Technical</span>

                    <h3>InnovateTon</h3>

                    <p class="event-description">
                        Collaborate with your team and transform innovative
                ideas into working solutions.
                    </p>

                    <div class="event-details">
                        <p>
                            <i class="fa-regular fa-calendar"></i>
                            January 20, 2027
                        </p>

                        <p>
                            <i class="fa-solid fa-location-dot"></i>
                            Main Auditorium
                        </p>

                        <p>
                            <i class="fa-solid fa-trophy"></i>
                            Prize Pool: ₹25,000
                        </p>
                    </div>

                    <a href="#" class="event-btn">View Details
                <i class="fa-solid fa-arrow-right"></i>
                    </a>

                </div>
            </asp:Panel>


            <!-- Event Card 3 -->
            <asp:Panel ID="pnlRoboWars"
                runat="server"
                CssClass="event-card"
                data-category="Technical">

                <div class="event-image">
                    <img src="images/robowars.jpg"
                        alt="RoboWars Event" />
                    <span class="event-status">Upcoming</span>
                </div>

                <div class="event-content">

                    <span class="event-category">Technical</span>

                    <h3>RoboWars 5.0</h3>

                    <p class="event-description">Experience robotic battles and demonstrate engineering, creativity, and innovation.</p>
                    <div class="event-details">
                        <p><i class="fa-regular fa-calendar"></i>January 22, 2027</p>
                        <p><i class="fa-solid fa-location-dot"></i>Workshop Area</p>
                        <p><i class="fa-solid fa-trophy"></i>Prize Pool: ₹20,000</p>
                    </div>
                    <a href="#" class="event-btn">View Details
                <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>
            </asp:Panel>
        </div>
    </section>

</asp:Content>
