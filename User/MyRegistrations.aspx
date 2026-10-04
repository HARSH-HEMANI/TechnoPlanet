<%@ Page Title="My Registrations"
    Language="C#"
    MasterPageFile="~/User/Participant.Master"
    AutoEventWireup="true"
    CodeBehind="MyRegistrations.aspx.cs"
    Inherits="TechnoPlanet.User.MyRegistrations" %>

<asp:Content ID="TitleContent"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    My Registrations | TechnoPlanet
</asp:Content>

<asp:Content ID="PageStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">
    <link href="../content/my-registrations.css"
          rel="stylesheet" />
</asp:Content>

<asp:Content ID="HeaderTitle"
    ContentPlaceHolderID="HeaderTitle"
    runat="server">
    My Registrations
</asp:Content>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="registrations-page">

        <div class="registrations-heading">
            <h1>My Registrations</h1>
            <p>
                View and track all your registered events.
            </p>
        </div>

        <!-- Registration Count -->

        <div class="registration-summary">
            <div class="summary-icon">
                <i class="fa-solid fa-ticket"></i>
            </div>

            <div>
                <h3>
                    <asp:Label
                        ID="lblRegistrationCount"
                        runat="server"
                        Text="0" />
                </h3>
                <p>Total Registrations</p>
            </div>
        </div>

        <!-- Registrations List -->

        <div class="registrations-list">

            <asp:Repeater
                ID="rptRegistrations"
                runat="server">

                <ItemTemplate>

                    <div class="registration-card">

                        <div class="registration-card-header">

                            <div>
                                <span class="registration-label">
                                    EVENT
                                </span>

                                <h3>
                                    <%#: Eval("EventName") %>
                                </h3>
                            </div>

                            <span class="registration-status">
                                <%#: Eval("RegistrationStatus") %>
                            </span>

                        </div>

                        <div class="registration-details">

                            <div class="registration-detail">
                                <i class="fa-regular fa-calendar"></i>

                                <div>
                                    <span>Event Date</span>
                                    <strong>
                                        <%# Eval("EventDate", "{0:dd MMM yyyy}") %>
                                    </strong>
                                </div>
                            </div>

                            <div class="registration-detail">
                                <i class="fa-solid fa-location-dot"></i>

                                <div>
                                    <span>Venue</span>
                                    <strong>
                                        <%#: Eval("Venue") %>
                                    </strong>
                                </div>
                            </div>

                            <div class="registration-detail">
                                <i class="fa-solid fa-clock"></i>

                                <div>
                                    <span>Registered On</span>
                                    <strong>
                                        <%# Eval("RegistrationDate", "{0:dd MMM yyyy}") %>
                                    </strong>
                                </div>
                            </div>

                            <div class="registration-detail">
                                <i class="fa-solid fa-users"></i>

                                <div>
                                    <span>Team</span>
                                    <strong>
                                        <%#: Eval("TeamName") == DBNull.Value
                                            || String.IsNullOrWhiteSpace(Convert.ToString(Eval("TeamName")))
                                            ? "Individual"
                                            : Eval("TeamName") %>
                                    </strong>
                                </div>
                            </div>

                        </div>

                        <div class="registration-card-footer">

                            <span>
                                Registration ID:
                                <%#: Eval("RegistrationID") %>
                            </span>

                            <a href='<%# ResolveUrl("~/EventDetails.aspx?EventID=" + Eval("EventID")) %>'
                               class="registration-view-btn">
                                View Event
                                <i class="fa-solid fa-arrow-right"></i>
                            </a>

                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

        <!-- Empty State -->

        <asp:Panel
            ID="pnlNoRegistrations"
            runat="server"
            Visible="false"
            CssClass="registrations-empty">

            <i class="fa-regular fa-folder-open"></i>

            <h3>No Registrations Yet</h3>

            <p>
                You haven't registered for any events.
                Explore events and find your next challenge!
            </p>

            <a href='<%= ResolveUrl("~/User/ParticipantEvents.aspx") %>'
               class="browse-events-btn">
                Browse Events
            </a>

        </asp:Panel>

    </div>

</asp:Content>