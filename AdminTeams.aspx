<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminTeams.aspx.cs"
    Inherits="TechnoPlanet.AdminTeams" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Teams
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageStyles" runat="server">
    <link href="content/admin-teams.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="HeaderTitle" runat="server">
    Teams
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="teams-page">

        <div class="page-heading">
            <div>
                <h1>Manage Teams</h1>
                <p>View registered teams and their members.</p>
            </div>
            <div class="teams-badge">
                <i class="fa-solid fa-people-group"></i>
                Team Directory
            </div>
        </div>

        <!-- Event Selection -->
        <div class="teams-card event-filter">
            <div>
                <h2>Select Event</h2>
                <p>Choose an event to view its registered teams.</p>
            </div>

            <asp:DropDownList ID="ddlEvents" runat="server"
                CssClass="teams-select"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlEvents_SelectedIndexChanged">
            </asp:DropDownList>
        </div>

        <!-- Teams Table -->
        <div class="teams-card">
            <div class="section-heading">
                <h2>Registered Teams</h2>
                <p>View team information and member details.</p>
            </div>

            <asp:Label ID="lblTeamMessage" runat="server"
                Visible="false" />

            <div class="teams-table-wrapper">
                <asp:GridView ID="gvTeams" runat="server"
                    AutoGenerateColumns="false"
                    DataKeyNames="RegistrationID"
                    OnRowCommand="gvTeams_RowCommand"
                    CssClass="teams-table"
                    GridLines="None"
                    EmptyDataText="No teams found for this event.">

                    <Columns>
                        <asp:BoundField DataField="RegistrationID"
                            HeaderText="Registration ID" />

                        <asp:BoundField DataField="TeamName"
                            HeaderText="Team Name" />

                        <asp:BoundField DataField="MemberCount"
                            HeaderText="Members" />

                        <asp:BoundField DataField="RegistrationDate"
                            HeaderText="Registration Date"
                            DataFormatString="{0:dd MMM yyyy}" />

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="btnViewMembers" runat="server"
                                    Text="View Members"
                                    CssClass="view-members-btn"
                                    CommandName="ViewMembers"
                                    CausesValidation="false" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                </asp:GridView>
            </div>
        </div>

        <!-- Members Modal -->
        <asp:Panel ID="pnlMembersModal" runat="server"
            CssClass="team-modal-overlay"
            Visible="false">

            <div class="team-modal">

                <div class="team-modal-header">
                    <h2>Team Members</h2>

                    <asp:Button ID="btnCloseModalTop" runat="server"
                        Text="×"
                        CssClass="team-modal-close"
                        OnClick="btnCloseModal_Click"
                        CausesValidation="false" />
                </div>

                <div class="team-modal-info">
                    <h3>Registration Information</h3>
                    <asp:Label ID="lblModalRegistrationID" runat="server" />
                    <br />
                    <asp:Label ID="lblModalTeamName" runat="server" />
                </div>

                <h3 class="team-modal-subtitle">Member Details</h3>

                <div class="teams-table-wrapper">
                    <asp:GridView ID="gvTeamMembers" runat="server"
                        AutoGenerateColumns="false"
                        CssClass="teams-table"
                        GridLines="None"
                        EmptyDataText="No members found.">

                        <Columns>
                            <asp:BoundField DataField="StudentName"
                                HeaderText="Name" />

                            <asp:BoundField DataField="EnrollmentNo"
                                HeaderText="Enrollment No." />

                            <asp:BoundField DataField="Email"
                                HeaderText="Email" />

                            <asp:BoundField DataField="Phone"
                                HeaderText="Phone" />

                            <asp:BoundField DataField="CollegeName"
                                HeaderText="College" />

                            <asp:BoundField DataField="MemberRole"
                                HeaderText="Role" />
                        </Columns>

                    </asp:GridView>
                </div>

                <div class="team-modal-footer">
                    <asp:Button ID="btnCloseModal" runat="server"
                        Text="Close"
                        CssClass="view-members-btn"
                        OnClick="btnCloseModal_Click"
                        CausesValidation="false" />
                </div>

            </div>
        </asp:Panel>

    </div>

</asp:Content>