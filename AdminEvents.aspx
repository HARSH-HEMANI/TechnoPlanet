
<%@ Page Title="Events"
    Language="C#"
    MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminEvents.aspx.cs"
    Inherits="TechnoPlanet.AdminEvents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Events
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    Events
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <link href="content/admin-events.css" rel="stylesheet" />

    <div class="event-admin-page">

        <!-- Header -->
        <div class="event-admin-header">
            <div>
                <h2>Manage Events</h2>
                <p>Create, update, and manage TechnoPlanet events.</p>
            </div>

            <asp:Button ID="btnAddNew" runat="server"
                Text="+ Add Event"
                CssClass="event-add-btn"
                OnClick="btnAddNew_Click" />
        </div>

        <!-- Add / Edit Modal -->
        <asp:Panel ID="pnlForm" runat="server"
            Visible="false"
            CssClass="event-modal-overlay">

            <div class="event-modal-content">

                <h3>
                    <asp:Label ID="lblFormTitle" runat="server"
                        Text="Add Event" />
                </h3>

                <asp:HiddenField ID="hfEventID" runat="server" />

                <!-- Event Name -->
                <div class="event-field">
                    <label>Event Name</label>

                    <asp:TextBox ID="txtEventName" runat="server"
                        CssClass="event-input"
                        MaxLength="150"
                        placeholder="Enter event name" />

                    <asp:RequiredFieldValidator ID="rfvEventName" runat="server"
                        ControlToValidate="txtEventName"
                        ErrorMessage="Event name is required."
                        ForeColor="Red"
                        ValidationGroup="EventForm" />
                </div>

                <!-- Description -->
                <div class="event-field">
                    <label>Description</label>

                    <asp:TextBox ID="txtDescription" runat="server"
                        TextMode="MultiLine"
                        Rows="3"
                        CssClass="event-input"
                        placeholder="Enter event description..." />

                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ErrorMessage="Description is required."
                        ForeColor="Red"
                        ValidationGroup="EventForm" />
                </div>

                <!-- Category -->
                <div class="event-field">
                    <label>Category</label>

                    <asp:DropDownList ID="ddlCategory" runat="server"
                        CssClass="event-input">
                    </asp:DropDownList>

                    <asp:RequiredFieldValidator ID="rfvCategory" runat="server"
                        ControlToValidate="ddlCategory"
                        InitialValue=""
                        ErrorMessage="Please select a category."
                        ForeColor="Red"
                        ValidationGroup="EventForm" />
                </div>

                <!-- Date and Venue -->
                <div class="event-form-row">

                    <div class="event-field">
                        <label>Event Date</label>

                        <asp:TextBox ID="txtEventDate" runat="server"
                            TextMode="Date"
                            CssClass="event-input" />

                        <asp:RequiredFieldValidator ID="rfvEventDate" runat="server"
                            ControlToValidate="txtEventDate"
                            ErrorMessage="Event date is required."
                            ForeColor="Red"
                            ValidationGroup="EventForm" />
                    </div>

                    <div class="event-field">
                        <label>Venue</label>

                        <asp:TextBox ID="txtVenue" runat="server"
                            CssClass="event-input"
                            MaxLength="150"
                            placeholder="Enter venue" />

                        <asp:RequiredFieldValidator ID="rfvVenue" runat="server"
                            ControlToValidate="txtVenue"
                            ErrorMessage="Venue is required."
                            ForeColor="Red"
                            ValidationGroup="EventForm" />
                    </div>

                </div>

                <!-- Prize Pool and Fee -->
                <div class="event-form-row">

                    <div class="event-field">
                        <label>Prize Pool</label>

                        <asp:TextBox ID="txtPrizePool" runat="server"
                            TextMode="Number"
                            CssClass="event-input"
                            placeholder="0" />
                    </div>

                    <div class="event-field">
                        <label>Participation Fee</label>

                        <asp:TextBox ID="txtParticipationFee" runat="server"
                            TextMode="Number"
                            CssClass="event-input"
                            placeholder="0" />
                    </div>

                </div>

                <!-- Participation -->
                <div class="event-form-row">

                    <div class="event-field">
                        <label>Participation Type</label>

                        <asp:DropDownList ID="ddlParticipationType" runat="server"
                            CssClass="event-input">
                            <asp:ListItem Value="Individual">Individual</asp:ListItem>
                            <asp:ListItem Value="Team">Team</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="event-field">
                        <label>Team Size</label>

                        <asp:TextBox ID="txtTeamSize" runat="server"
                            TextMode="Number"
                            CssClass="event-input"
                            Text="1" />
                    </div>

                </div>

                <!-- Status -->
                <div class="event-field">
                    <label>Event Status</label>

                    <asp:DropDownList ID="ddlEventStatus" runat="server"
                        CssClass="event-input">
                        <asp:ListItem Value="Upcoming">Upcoming</asp:ListItem>
                        <asp:ListItem Value="Ongoing">Ongoing</asp:ListItem>
                        <asp:ListItem Value="Completed">Completed</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <!-- Image -->
                <div class="event-field">
                    <label>Image Path</label>

                    <asp:TextBox ID="txtImagePath" runat="server"
                        CssClass="event-input"
                        MaxLength="250"
                        placeholder="images/events/event.png" />
                </div>

                <!-- Actions -->
                <div class="event-form-actions">

                    <asp:Button ID="btnSave" runat="server"
                        Text="Save Event"
                        CssClass="event-save-btn"
                        ValidationGroup="EventForm"
                        OnClick="btnSave_Click" />

                    <asp:Button ID="btnCancel" runat="server"
                        Text="Cancel"
                        CausesValidation="false"
                        CssClass="event-cancel-btn"
                        OnClick="btnCancel_Click" />

                </div>

            </div>
        </asp:Panel>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="event-message" />

        <!-- Events Table -->
        <div class="event-table-card">

            <h3>All Events</h3>

            <asp:GridView ID="gvEvents" runat="server"
                AutoGenerateColumns="false"
                CssClass="event-table"
                GridLines="None"
                DataKeyNames="EventID"
                EmptyDataText="No events found."
                OnRowCommand="gvEvents_RowCommand">

                <Columns>

                    <asp:BoundField DataField="EventID"
                        HeaderText="ID" />

                    <asp:BoundField DataField="EventName"
                        HeaderText="Event Name" />

                    <asp:BoundField DataField="CategoryName"
                        HeaderText="Category" />

                    <asp:BoundField DataField="EventDate"
                        HeaderText="Date"
                        DataFormatString="{0:dd MMM yyyy}" />

                    <asp:BoundField DataField="ParticipationType"
                        HeaderText="Type" />

                    <asp:BoundField DataField="EventStatus"
                        HeaderText="Status" />

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>

                            <asp:LinkButton ID="btnEdit" runat="server"
                                Text="Edit"
                                CommandName="EditEvent"
                                CommandArgument='<%# Eval("EventID") %>'
                                CausesValidation="false"
                                CssClass="event-action-btn" />

                            <asp:LinkButton ID="btnDelete" runat="server"
                                Text="Delete"
                                CommandName="DeleteEvent"
                                CommandArgument='<%# Eval("EventID") %>'
                                CausesValidation="false"
                                CssClass="event-delete-btn" />

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>