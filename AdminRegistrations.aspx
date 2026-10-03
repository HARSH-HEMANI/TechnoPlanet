<%@ Page Title="Registrations" Language="C#" MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminRegistrations.aspx.cs"
    Inherits="TechnoPlanet.AdminRegistrations" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Registrations
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageStyles" runat="server">

    <link href="content/admin-registrations.css" rel="stylesheet" />

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="HeaderTitle" runat="server">
    Registrations
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="registrations-page">
        <div class="admin-page-heading">
            <div>
                <h1>Manage Registrations</h1>
                <p>View event registrations and participant details.</p>
            </div>
        </div>

        <!-- Event Selection -->
        <div class="admin-card">

            <h3>Select Event</h3>
            <p>Choose an event to view its registrations.</p>

            <asp:DropDownList
                ID="ddlEvents"
                runat="server"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlEvents_SelectedIndexChanged">
            </asp:DropDownList>

        </div>

        <!-- Registration List -->
        <div class="admin-card">

            <h3>Event Registrations</h3>

            <asp:Label
                ID="lblRegistrationMessage"
                runat="server"
                Visible="false">
        </asp:Label>

            <asp:GridView
                ID="gvRegistrations"
                runat="server"
                AutoGenerateColumns="false"
                DataKeyNames="RegistrationID"
                OnRowCommand="gvRegistrations_RowCommand"
                CssClass="admin-table"
                GridLines="None"
                EmptyDataText="No registrations found for this event.">

                <Columns>

                    <asp:BoundField
                        DataField="RegistrationID"
                        HeaderText="Registration ID" />

                    <asp:BoundField
                        DataField="ParticipantName"
                        HeaderText="Participant / Team" />

                    <asp:BoundField
                        DataField="RegistrationDate"
                        HeaderText="Registration Date"
                        DataFormatString="{0:dd MMM yyyy}" />

                    <asp:BoundField
                        DataField="RegistrationStatus"
                        HeaderText="Status" />

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:Button
                                ID="btnViewMembers"
                                runat="server"
                                Text="View Details"
                                CommandName="ViewMembers"
                                CommandArgument='<%# Eval("RegistrationID") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

        <!-- Team / Participant Details -->
        <!-- Registration Details Modal -->
        <asp:Panel
            ID="pnlRegistrationModal"
            runat="server"
            Visible="false"
            CssClass="registration-modal-overlay">

            <div class="registration-modal">

                <div class="registration-modal-header">
                    <h2>Registration Details</h2>

                    <asp:Button
                        ID="btnCloseModal"
                        runat="server"
                        Text="✕"
                        CssClass="modal-close-button"
                        OnClick="btnCloseModal_Click" />
                </div>

                <div class="registration-modal-info">

                    <h3>Registration Information</h3>

                    <asp:Label
                        ID="lblSelectedRegistration"
                        runat="server">
            </asp:Label>

                </div>

                <h3>Team Members</h3>

                <asp:GridView
                    ID="gvTeamMembers"
                    runat="server"
                    AutoGenerateColumns="false"
                    CssClass="admin-table"
                    GridLines="None"
                    EmptyDataText="No participant details available.">

                    <Columns>

                        <asp:BoundField DataField="StudentName" HeaderText="Name" />

                        <asp:BoundField DataField="EnrollmentNo" HeaderText="Enrollment No." />

                        <asp:BoundField DataField="Email" HeaderText="Email" />

                        <asp:BoundField DataField="Phone" HeaderText="Phone" />

                        <asp:BoundField DataField="CollegeName" HeaderText="College" />

                        <asp:TemplateField HeaderText="Role">
                            <ItemTemplate>
                                <%# Convert.ToBoolean(Eval("IsLeader")) ? "Team Leader" : "Member" %>
                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

                <div style="text-align: right;">
                    <asp:Button
                        ID="btnCloseModalBottom"
                        runat="server"
                        Text="Close"
                        CssClass="modal-close-button"
                        OnClick="btnCloseModal_Click" />
                </div>

            </div>

        </asp:Panel>
    </div>

</asp:Content>
