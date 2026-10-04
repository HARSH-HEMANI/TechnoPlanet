<%@ Page Title="Team Management"
    Language="C#"
    MasterPageFile="~/User/Participant.Master"
    AutoEventWireup="true"
    CodeBehind="TeamManagement.aspx.cs"
    Inherits="TechnoPlanet.User.TeamManagement" %>

<asp:Content ID="TitleContent"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Team Management | TechnoPlanet
</asp:Content>

<asp:Content ID="PageStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">

    <link href="<%= ResolveUrl("~/content/team-management.css") %>"
          rel="stylesheet" />

</asp:Content>

<asp:Content ID="HeaderTitle"
    ContentPlaceHolderID="HeaderTitle"
    runat="server">
    Team Management
</asp:Content>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <!-- ==============================
         TEAM MANAGEMENT PAGE
    =============================== -->

    <div class="team-page">

        <div class="team-heading">
            <h1>My Teams</h1>
            <p>View your teams, teammates, and participation details.</p>
        </div>

        <!-- Team Cards -->

        <div class="teams-grid">

            <asp:Repeater ID="rptTeams"
                runat="server"
                OnItemDataBound="rptTeams_ItemDataBound">

                <ItemTemplate>

                    <div class="team-card">

                        <!-- Card Header -->

                        <div class="team-card-header">

                            <div class="team-icon">
                                <i class="fa-solid fa-people-group"></i>
                            </div>

                            <span class="team-status">
                                <%#: Eval("RegistrationStatus") %>
                            </span>

                        </div>

                        <!-- Card Body -->

                        <div class="team-card-body">

                            <span class="team-event-label">
                                EVENT
                            </span>

                            <h3>
                                <%#: Eval("EventName") %>
                            </h3>

                            <div class="team-name">

                                <i class="fa-solid fa-users"></i>

                                <%#: String.IsNullOrWhiteSpace(
                                    Convert.ToString(Eval("TeamName")))
                                    ? "Individual Participation"
                                    : Eval("TeamName") %>

                            </div>

                            <!-- Event Information -->

                            <div class="team-meta">

                                <div>
                                    <i class="fa-regular fa-calendar"></i>

                                    <span>
                                        <%# Eval("EventDate", "{0:dd MMM yyyy}") %>
                                    </span>
                                </div>

                                <div>
                                    <i class="fa-solid fa-location-dot"></i>

                                    <span>
                                        <%#: Eval("Venue") %>
                                    </span>
                                </div>

                            </div>

                            <!-- Team Members Heading -->

                            <div class="team-members-heading">

                                <strong>Team Members</strong>

                                <span class="member-count">
                                    <%# Eval("MemberCount") %> Members
                                </span>

                            </div>

                            <!-- Team Members -->

                            <asp:Repeater ID="rptMembers"
                                runat="server">

                                <ItemTemplate>

                                    <div class="team-member">

                                        <div class="member-avatar">
                                            <%#: String.IsNullOrEmpty(
                                                Convert.ToString(Eval("StudentName")))
                                                ? "?"
                                                : Convert.ToString(Eval("StudentName"))
                                                    .Substring(0, 1).ToUpper() %>
                                        </div>

                                        <div class="member-info">

                                            <strong>
                                                <%#: Eval("StudentName") %>
                                            </strong>

                                            <span>
                                                <%#: Eval("EnrollmentNo") %>
                                            </span>

                                        </div>

                                        <asp:Label ID="lblLeader"
                                            runat="server"
                                            Visible='<%# Convert.ToBoolean(Eval("IsLeader")) %>'
                                            CssClass="leader-badge"
                                            Text="Leader" />

                                    </div>

                                </ItemTemplate>

                            </asp:Repeater>

                            <!-- Edit Team Button -->

                            <asp:Button ID="btnEditTeam"
                                runat="server"
                                Text="Edit Team"
                                CssClass="edit-team-btn"
                                CommandArgument='<%# Eval("RegistrationID") %>'
                                OnClick="btnEditTeam_Click"
                                CausesValidation="false"
                                UseSubmitBehavior="true" />

                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

        <!-- Empty State -->

        <asp:Panel ID="pnlNoTeams"
            runat="server"
            Visible="false"
            CssClass="teams-empty">

            <i class="fa-solid fa-people-group"></i>

            <h3>No Teams Yet</h3>

            <p>
                You haven't joined any event teams yet.
                Browse events and register to get started.
            </p>

            <a href="<%= ResolveUrl("~/User/ParticipantEvents.aspx") %>"
               class="browse-teams-btn">
                Explore Events
            </a>

        </asp:Panel>

    </div>


    <!-- ==============================
         EDIT TEAM MODAL
    =============================== -->

    <asp:Panel ID="pnlEditTeam"
        runat="server"
        Visible="false"
        CssClass="edit-team-modal">

        <div class="edit-team-modal-content">

            <!-- Modal Header -->

            <div class="edit-team-modal-header">

                <h2>Edit Team</h2>

                <asp:Button ID="btnCloseModal"
                    runat="server"
                    Text="×"
                    CssClass="modal-close-btn"
                    OnClick="btnCancelEdit_Click"
                    CausesValidation="false" />

            </div>

            <!-- Selected Registration ID -->

            <asp:HiddenField ID="hfRegistrationID"
                runat="server" />

            <!-- Edit Form -->

            <div class="edit-team-form">

                <!-- Team Name -->

                <div class="form-group">

                    <asp:Label ID="lblTeamName"
                        runat="server"
                        AssociatedControlID="txtTeamName"
                        Text="Team Name" />

                    <asp:TextBox ID="txtTeamName"
                        runat="server"
                        MaxLength="100"
                        CssClass="edit-input" />

                </div>

                <h3>Member Details</h3>

                <!-- Editable Members -->

                <asp:Repeater ID="rptEditMembers"
                    runat="server"
                    OnItemDataBound="rptEditMembers_ItemDataBound">

                    <ItemTemplate>

                        <div class="edit-member-row">

                            <asp:HiddenField ID="hfMemberID"
                                runat="server"
                                Value='<%# Eval("MemberID") %>' />

                            <asp:HiddenField ID="hfIsLeader"
                                runat="server"
                                Value='<%# Eval("IsLeader") %>' />

                            <!-- Student Name -->

                            <div class="form-group">

                                <label>Student Name</label>

                                <asp:TextBox ID="txtMemberName"
                                    runat="server"
                                    Text='<%# Eval("StudentName") %>'
                                    CssClass="edit-input"
                                    MaxLength="100" />

                            </div>

                            <!-- Enrollment Number -->

                            <div class="form-group">

                                <label>Enrollment Number</label>

                                <asp:TextBox ID="txtEnrollment"
                                    runat="server"
                                    Text='<%# Eval("EnrollmentNo") %>'
                                    CssClass="edit-input"
                                    MaxLength="30"
                                    ReadOnly="true" />

                            </div>

                            <!-- Email -->

                            <div class="form-group">

                                <label>Email</label>

                                <asp:TextBox ID="txtEmail"
                                    runat="server"
                                    Text='<%# Eval("Email") %>'
                                    CssClass="edit-input"
                                    MaxLength="100" />

                            </div>

                            <!-- Phone -->

                            <div class="form-group">

                                <label>Phone</label>

                                <asp:TextBox ID="txtPhone"
                                    runat="server"
                                    Text='<%# Eval("Phone") %>'
                                    CssClass="edit-input"
                                    MaxLength="15" />

                            </div>

                            <!-- College -->

                            <div class="form-group">

                                <label>College Name</label>

                                <asp:TextBox ID="txtCollege"
                                    runat="server"
                                    Text='<%# Eval("CollegeName") %>'
                                    CssClass="edit-input"
                                    MaxLength="150" />

                            </div>

                            <!-- Role -->

                            <asp:Label ID="lblMemberRole"
                                runat="server"
                                CssClass="leader-badge"
                                Text='<%# Convert.ToBoolean(Eval("IsLeader"))
                                    ? "Team Leader"
                                    : "Member" %>' />

                        </div>

                    </ItemTemplate>

                </asp:Repeater>

                <!-- Validation / Feedback Message -->

                <asp:Label ID="lblEditMessage"
                    runat="server"
                    CssClass="edit-message"
                    EnableViewState="true" />

                <!-- Modal Buttons -->

                <div class="edit-team-actions">

                    <asp:Button ID="btnCancelEdit"
                        runat="server"
                        Text="Cancel"
                        CssClass="cancel-edit-btn"
                        OnClick="btnCancelEdit_Click"
                        CausesValidation="false" />

                    <asp:Button ID="btnSaveTeam"
                        runat="server"
                        Text="Save Changes"
                        CssClass="save-edit-btn"
                        OnClick="btnSaveTeam_Click"
                        CausesValidation="false" />

                </div>

            </div>

        </div>

    </asp:Panel>

</asp:Content>