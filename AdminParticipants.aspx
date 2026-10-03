
<%@ Page Title="Participants"
    Language="C#"
    MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminParticipants.aspx.cs"
    Inherits="TechnoPlanet.AdminParticipants" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Participants
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    Participants
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageStyles" runat="server">
    <link href="<%= ResolveUrl("~/content/admin-participants.css") %>" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="participant-admin-page">

        <!-- Page Header -->
        <div class="participant-admin-header">
            <div>
                <h2>Manage Participants</h2>
                <p>View and search participants registered for TechnoPlanet events.</p>
            </div>
        </div>

        <!-- Filters -->
        <div class="participant-filter-card">

            <div class="participant-filter-field">
                <label>Filter by Event</label>

                <asp:DropDownList ID="ddlEvents" runat="server"
                    CssClass="participant-input"
                    AutoPostBack="true"
                    OnSelectedIndexChanged="ddlEvents_SelectedIndexChanged">
                </asp:DropDownList>
            </div>

            <div class="participant-filter-field">
                <label>Search Participant</label>

                <asp:TextBox ID="txtSearch" runat="server"
                    CssClass="participant-input"
                    placeholder="Name or enrollment number" />
            </div>

            <div class="participant-filter-actions">

                <asp:Button ID="btnSearch" runat="server"
                    Text="Search"
                    CssClass="participant-search-btn"
                    OnClick="btnSearch_Click" />

                <asp:Button ID="btnReset" runat="server"
                    Text="Reset"
                    CssClass="participant-reset-btn"
                    CausesValidation="false"
                    OnClick="btnReset_Click" />

            </div>

        </div>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="participant-message" />

        <!-- Participants Table -->
        <div class="participant-table-card">

            <div class="participant-table-header">
                <h3>Registered Participants</h3>
            </div>

            <asp:GridView ID="gvParticipants" runat="server"
                AutoGenerateColumns="false"
                CssClass="participant-table"
                GridLines="None"
                DataKeyNames="MemberID"
                EmptyDataText="No participants found."
                OnRowCommand="gvParticipants_RowCommand">

                <Columns>

                    <asp:BoundField DataField="MemberID"
                        HeaderText="ID" />

                    <asp:BoundField DataField="StudentName"
                        HeaderText="Participant Name" />

                    <asp:BoundField DataField="EnrollmentNo"
                        HeaderText="Enrollment No." />

                    <asp:BoundField DataField="Email"
                        HeaderText="Email" />

                    <asp:BoundField DataField="Phone"
                        HeaderText="Phone" />

                    <asp:BoundField DataField="EventName"
                        HeaderText="Event" />

                    <asp:BoundField DataField="TeamName"
                        HeaderText="Team" />

                    <asp:BoundField DataField="ParticipantRole"
                        HeaderText="Role" />

                    <asp:TemplateField HeaderText="Details">
                        <ItemTemplate>

                            <asp:LinkButton ID="btnView" runat="server"
                                Text="View"
                                CommandName="ViewParticipant"
                                CommandArgument='<%# Eval("MemberID") %>'
                                CausesValidation="false"
                                CssClass="participant-view-btn" />

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

        <!-- Participant Details Modal -->
        <asp:Panel ID="pnlDetails" runat="server"
            Visible="false"
            CssClass="participant-modal-overlay">

            <div class="participant-modal-content">

                <h3>Participant Details</h3>

                <div class="participant-details-grid">

                    <div class="participant-detail-item">
                        <span>Participant Name</span>
                        <strong>
                            <asp:Label ID="lblName" runat="server" />
                        </strong>
                    </div>

                    <div class="participant-detail-item">
                        <span>Enrollment Number</span>
                        <strong>
                            <asp:Label ID="lblEnrollment" runat="server" />
                        </strong>
                    </div>

                    <div class="participant-detail-item">
                        <span>Email</span>
                        <strong>
                            <asp:Label ID="lblEmail" runat="server" />
                        </strong>
                    </div>

                    <div class="participant-detail-item">
                        <span>Phone</span>
                        <strong>
                            <asp:Label ID="lblPhone" runat="server" />
                        </strong>
                    </div>

                    <div class="participant-detail-item">
                        <span>College</span>
                        <strong>
                            <asp:Label ID="lblCollege" runat="server" />
                        </strong>
                    </div>

                    <div class="participant-detail-item">
                        <span>Event</span>
                        <strong>
                            <asp:Label ID="lblEvent" runat="server" />
                        </strong>
                    </div>

                    <div class="participant-detail-item">
                        <span>Team</span>
                        <strong>
                            <asp:Label ID="lblTeam" runat="server" />
                        </strong>
                    </div>

                    <div class="participant-detail-item">
                        <span>Role</span>
                        <strong>
                            <asp:Label ID="lblRole" runat="server" />
                        </strong>
                    </div>

                </div>

                <div class="participant-modal-actions">

                    <asp:Button ID="btnCloseModal" runat="server"
                        Text="Close"
                        CssClass="participant-close-btn"
                        CausesValidation="false"
                        OnClick="btnCloseModal_Click" />

                </div>

            </div>
        </asp:Panel>

    </div>

</asp:Content>