<%@ Page Title="Announcements"
    Language="C#"
    MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminAnnouncements.aspx.cs"
    Inherits="TechnoPlanet.AdminAnnouncements" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Announcements
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    Announcements
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <link href="content/admin-announcements.css" rel="stylesheet" />

    <div class="announcement-page">

        <div class="announcement-header">
            <div>
                <h2>Manage Announcements</h2>
                <p>Create, edit, publish, and manage event announcements.</p>
            </div>

            <asp:Button ID="btnAddNew" runat="server"
                Text="+ Add Announcement"
                CssClass="announcement-add-btn"
                OnClick="btnAddNew_Click" />
        </div>

        <!-- Add / Edit Form -->
        <asp:Panel ID="pnlForm" runat="server"
            Visible="false"
            CssClass="announcement-modal-overlay">

            <div class="announcement-modal-content">

                <h3>
                    <asp:Label ID="lblFormTitle" runat="server"
                        Text="Add Announcement" />
                </h3>

                <asp:HiddenField ID="hfAnnouncementID" runat="server" />

                <div class="announcement-field">
                    <label>Announcement Title</label>
                    <asp:TextBox ID="txtTitle" runat="server"
                        CssClass="announcement-input"
                        MaxLength="150"
                        placeholder="Enter announcement title" />

                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server"
                        ControlToValidate="txtTitle"
                        ErrorMessage="Title is required."
                        ForeColor="Red"
                        ValidationGroup="AnnouncementForm" />
                </div>

                <div class="announcement-field">
                    <label>Description</label>
                    <asp:TextBox ID="txtDescription" runat="server"
                        TextMode="MultiLine"
                        Rows="5"
                        CssClass="announcement-input"
                        placeholder="Write announcement details..." />

                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server"
                        ControlToValidate="txtDescription"
                        ErrorMessage="Description is required."
                        ForeColor="Red"
                        ValidationGroup="AnnouncementForm" />
                </div>

                <div class="announcement-form-actions">
                    <asp:Button ID="btnSave" runat="server"
                        Text="Save Announcement"
                        CssClass="announcement-save-btn"
                        ValidationGroup="AnnouncementForm"
                        OnClick="btnSave_Click" />

                    <asp:Button ID="btnCancel" runat="server"
                        Text="Cancel"
                        CausesValidation="false"
                        CssClass="announcement-cancel-btn"
                        OnClick="btnCancel_Click" />
                </div>
            </div>
        </asp:Panel>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="announcement-message" />

        <!-- Announcements Table -->
        <div class="announcement-table-card">

            <h3>All Announcements</h3>

            <asp:GridView ID="gvAnnouncements" runat="server"
                AutoGenerateColumns="false"
                CssClass="announcement-table"
                GridLines="None"
                DataKeyNames="AnnouncementID"
                EmptyDataText="No announcements found."
                OnRowCommand="gvAnnouncements_RowCommand">

                <Columns>

                    <asp:BoundField DataField="AnnouncementID"
                        HeaderText="ID" />

                    <asp:BoundField DataField="Title"
                        HeaderText="Title" />

                    <asp:BoundField DataField="CreatedAt"
                        HeaderText="Created"
                        DataFormatString="{0:dd MMM yyyy}" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# Convert.ToBoolean(Eval("IsPublished"))
                                ? "Published" : "Draft" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>

                            <asp:LinkButton ID="btnEdit" runat="server"
                                Text="Edit"
                                CommandName="EditAnnouncement"
                                CommandArgument='<%# Eval("AnnouncementID") %>'
                                CausesValidation="false"
                                CssClass="announcement-action-btn" />

                            <asp:LinkButton ID="btnToggle" runat="server"
                                Text='<%# Convert.ToBoolean(Eval("IsPublished"))
                                    ? "Unpublish" : "Publish" %>'
                                CommandName="TogglePublish"
                                CommandArgument='<%# Eval("AnnouncementID") %>'
                                CausesValidation="false"
                                CssClass="announcement-action-btn" />

                            <asp:LinkButton ID="btnDelete" runat="server"
                                Text="Delete"
                                CommandName="DeleteAnnouncement"
                                CommandArgument='<%# Eval("AnnouncementID") %>'
                                CausesValidation="false"
                                CssClass="announcement-delete-btn" />

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>
