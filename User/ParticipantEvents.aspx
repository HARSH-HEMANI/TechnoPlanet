<%@ Page Title="Browse Events"
    Language="C#"
    MasterPageFile="~/User/Participant.Master"
    AutoEventWireup="true"
    CodeBehind="ParticipantEvents.aspx.cs"
    Inherits="TechnoPlanet.User.ParticipantEvents" %>

<asp:Content ID="TitleContent"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Browse Events | TechnoPlanet
</asp:Content>

<asp:Content ID="PageStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">
    <link href="../content/participant-events.css"
        rel="stylesheet" />
</asp:Content>

<asp:Content ID="HeaderTitle"
    ContentPlaceHolderID="HeaderTitle"
    runat="server">
    Browse Events
</asp:Content>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="events-page">

        <!-- PAGE HEADING -->

        <div class="events-heading">
            <div>
                <h1>Explore Events</h1>
                <p>
                    Discover exciting events and find your next challenge.
               
                </p>
            </div>
        </div>

        <!-- CATEGORY FILTER -->

        <div class="events-filter">

            <div class="filter-label">
                <i class="fa-solid fa-filter"></i>
                <span>Filter by Category</span>
            </div>

            <asp:DropDownList
                ID="ddlCategory"
                runat="server"
                CssClass="category-select"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
            </asp:DropDownList>

        </div>

        <!-- EVENT COUNT -->

        <div class="events-count">
            <h2>Available Events</h2>

            <asp:Label
                ID="lblEventCount"
                runat="server"
                Text="Loading events..." />
        </div>

        <!-- EVENT CARDS -->

        <div class="events-grid">

            <asp:Repeater
                ID="rptEvents"
                runat="server">

                <ItemTemplate>

                    <div class="participant-event-card">

                        <div class="event-image-wrapper">

                            <img
                                src='<%# GetEventImageUrl(Eval("ImagePath"), Eval("EventName")) %>'
                                alt='<%#: Eval("EventName") %>'
                                class="event-image"
                                onerror="this.onerror=null; this.src='<%= ResolveUrl("~/images/technoplanet-logo.png") %>';" />

                            <span class="event-category">
                                <%#: Eval("CategoryName") %>
                            </span>

                        </div>

                        <div class="event-card-body">

                            <div class="event-status">
                                <%#: Eval("EventStatus") %>
                            </div>

                            <h3>
                                <%#: Eval("EventName") %>
                            </h3>

                            <p class="event-description">
                                <%#: Eval("Description") %>
                            </p>

                            <div class="event-info">

                                <div>
                                    <i class="fa-regular fa-calendar"></i>
                                    <span>
                                        <%# Eval("EventDate", "{0:dd MMM yyyy}") %>
                                    </span>
                                </div>

                                <div>
                                    <i class="fa-solid fa-location-dot"></i>
                                    <span><%#: Eval("Venue") %></span>
                                </div>

                                <div>
                                    <i class="fa-solid fa-trophy"></i>
                                    <span>Prize Pool:
                                       
                                        <%# Eval("PrizePool", "{0:C0}") %>
                                    </span>
                                </div>

                            </div>

                            <div class="event-card-actions">

                                <a
                                    class="event-details-btn"
                                    href='<%# ResolveUrl("~/EventDetails.aspx?EventID=" + Eval("EventID")) %>'>View Details
                                   
                                    <i class="fa-solid fa-arrow-right"></i>
                                </a>

                            </div>

                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

        <!-- EMPTY STATE -->

        <asp:Panel
            ID="pnlNoEvents"
            runat="server"
            Visible="false"
            CssClass="events-empty">

            <i class="fa-regular fa-calendar-xmark"></i>

            <h3>No Events Found</h3>

            <p>
                There are currently no events available in this category.
           
            </p>

        </asp:Panel>

    </div>

</asp:Content>
