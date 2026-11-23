<%@ Page Title="Event Details"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="EventDetails.aspx.cs"
    Inherits="TechnoPlanet.EventDetails" %>

<asp:Content ID="TitleContent"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Event Details | TechnoPlanet
</asp:Content>

<asp:Content ID="PageStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">

    <link href="<%= ResolveUrl("~/content/event-details.css") %>"
        rel="stylesheet" />

</asp:Content>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <section class="event-details-page">

        <asp:Panel ID="pnlEventDetails"
            runat="server">

            <div class="event-detail-card">

                <!-- LEFT COLUMN -->
                <div class="event-detail-content">

                    <div class="event-detail-image">

                        <asp:Image ID="imgEvent"
                            runat="server"
                            AlternateText="Event Image" />

                        <span class="event-status">
                            <asp:Label ID="lblStatus"
                                runat="server" />
                        </span>

                    </div>

                    <span class="event-category">
                        <asp:Label ID="lblCategory"
                            runat="server" />
                    </span>

                    <h1>
                        <asp:Label ID="lblEventName"
                            runat="server" />
                    </h1>

                    <p class="event-description">
                        <asp:Label ID="lblDescription"
                            runat="server" />
                    </p>

                    <div class="event-about">

                        <h2>About the Event</h2>

                        <p>
                            Discover the challenge, showcase your abilities,
                and put your creativity and technical knowledge
                into action.
           
                        </p>

                    </div>

                    <!-- Inside pnlEventDetails -->
                    <asp:HyperLink ID="lnkBack" runat="server" CssClass="back-btn" NavigateUrl="~/Events.aspx">
    <i class="fa-solid fa-arrow-left"></i>
    Back to Events
                    </asp:HyperLink>

                </div>


                <!-- RIGHT COLUMN -->
                <div class="event-detail-sidebar">

                    <div class="event-info-card">

                        <h2>Event Information</h2>

                        <div class="sidebar-detail">

                            <i class="fa-regular fa-calendar"></i>

                            <div>
                                <span>Event Date</span>
                                <strong>
                                    <asp:Label ID="lblDate"
                                        runat="server" />
                                </strong>
                            </div>

                        </div>

                        <div class="sidebar-detail">

                            <i class="fa-solid fa-location-dot"></i>

                            <div>
                                <span>Venue</span>
                                <strong>
                                    <asp:Label ID="lblVenue"
                                        runat="server" />
                                </strong>
                            </div>

                        </div>

                        <div class="sidebar-detail">

                            <i class="fa-solid fa-trophy"></i>

                            <div>
                                <span>Prize Pool</span>
                                <strong>₹<asp:Label ID="lblPrizePool"
                                    runat="server" />
                                </strong>
                            </div>

                        </div>

                        <div class="sidebar-detail">

                            <i class="fa-solid fa-users"></i>

                            <div>
                                <span>Participation Type</span>
                                <strong>
                                    <asp:Label ID="lblParticipationType"
                                        runat="server" />
                                </strong>
                            </div>

                        </div>

                        <div class="sidebar-detail">

                            <i class="fa-solid fa-user-group"></i>

                            <div>
                                <span>Team Size</span>
                                <strong>
                                    <asp:Label ID="lblTeamSize"
                                        runat="server" />
                                </strong>
                            </div>

                        </div>

                        <div class="sidebar-detail">

                            <i class="fa-solid fa-indian-rupee-sign"></i>

                            <div>
                                <span>Participation Fee</span>
                                <strong>₹<asp:Label ID="lblFee"
                                    runat="server" />
                                </strong>
                            </div>

                        </div>

                        <div class="sidebar-status">
                            <span>Event Status</span>
                            <strong>See status above</strong>
                        </div>

                        <asp:HyperLink ID="lnkRegister"
                            runat="server"
                            CssClass="register-event-btn">
                            Register for this Event
                            <i class="fa-solid fa-arrow-right"></i>
                        </asp:HyperLink>
                    </div>

                </div>

            </div>

        </asp:Panel>

        <asp:Panel ID="pnlNotFound"
            runat="server"
            Visible="false"
            CssClass="event-not-found">

            <i class="fa-regular fa-calendar-xmark"></i>

            <h2>Event Not Found</h2>

            <p>The requested event could not be found.</p>

            <!-- Inside pnlNotFound -->
<asp:HyperLink ID="lnkNotFoundBack" runat="server" CssClass="back-btn" NavigateUrl="~/Events.aspx">
    Back to Events
</asp:HyperLink>

        </asp:Panel>

    </section>

</asp:Content>
