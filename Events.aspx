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

            <asp:Repeater ID="rptEvents" runat="server">

                <ItemTemplate>

                    <div class="event-card"
                        data-category='<%# Eval("CategoryName") %>'>

                        <div class="event-image">

                            <img src='<%# ResolveUrl("~/" + Eval("ImagePath")) %>'
                                alt='<%# Eval("EventName") %>' />

                            <span class="event-status">
                                <%# Eval("EventStatus") %>
                    </span>

                        </div>

                        <div class="event-content">

                            <span class="event-category">
                                <%# Eval("CategoryName") %>
                    </span>

                            <h3>
                                <%# Eval("EventName") %>
                    </h3>

                            <p class="event-description">
                                <%# Eval("Description") %>
                            </p>

                            <div class="event-details">

                                <p>
                                    <i class="fa-regular fa-calendar"></i>
                                    <%# Eval("EventDate", "{0:MMMM dd, yyyy}") %>
                                </p>

                                <p>
                                    <i class="fa-solid fa-location-dot"></i>
                                    <%# Eval("Venue") %>
                                </p>

                                <p>
                                    <i class="fa-solid fa-trophy"></i>
                                    Prize Pool: ₹<%# Eval("PrizePool", "{0:N2}") %>
                                </p>

                            </div>

                            <a href='<%# ResolveUrl("~/EventDetails.aspx?EventID=" + Eval("EventID")) %>'
                                class="event-btn">View Details
   
                                <i class="fa-solid fa-arrow-right"></i>
                            </a>

                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

            <asp:Panel ID="pnlNoEvents"
                runat="server"
                Visible="false"
                CssClass="no-events">

                <i class="fa-regular fa-calendar-xmark"></i>

                <h3>No Events Found</h3>

                <p>There are currently no events available in this category. Please check back later!</p>
            </asp:Panel>

        </div>
    </section>

</asp:Content>
