<%@ Page Title="Settings" Language="C#"
    MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminSettings.aspx.cs"
    Inherits="TechnoPlanet.AdminSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Settings
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    Settings
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageStyles" runat="server">
    <link href="<%= ResolveUrl("~/content/admin-settings.css") %>" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="settings-page">

        <div class="settings-heading">
            <h1>Admin Settings</h1>
            <p>Manage portal configuration and administrator information.</p>
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="settings-message"></asp:Label>

        <!-- Admin Profile -->
        <div class="settings-card">

            <div class="settings-card-heading">
                <h2>Admin Profile</h2>
                <p>Manage administrator details.</p>
            </div>

            <div class="settings-form-grid">

                <div class="settings-field">
                    <label>Admin Name</label>
                    <asp:TextBox ID="txtAdminName" runat="server"
                        CssClass="settings-input"
                        MaxLength="100"
                        placeholder="Enter admin name">
                    </asp:TextBox>
                </div>

                <div class="settings-field">
                    <label>Admin Email</label>
                    <asp:TextBox ID="txtAdminEmail" runat="server"
                        CssClass="settings-input"
                        TextMode="Email"
                        MaxLength="100"
                        placeholder="Enter admin email">
                    </asp:TextBox>
                </div>

            </div>
        </div>

        <!-- Portal Information -->
        <div class="settings-card">

            <div class="settings-card-heading">
                <h2>Portal Information</h2>
                <p>Configure the event portal details.</p>
            </div>

            <div class="settings-form-grid">

                <div class="settings-field">
                    <label>Portal Name</label>
                    <asp:TextBox ID="txtPortalName" runat="server"
                        CssClass="settings-input"
                        MaxLength="100"
                        placeholder="Enter portal name">
                    </asp:TextBox>
                </div>

                <div class="settings-field">
                    <label>Edition / Year</label>
                    <asp:TextBox ID="txtEdition" runat="server"
                        CssClass="settings-input"
                        MaxLength="30"
                        placeholder="e.g. 2026">
                    </asp:TextBox>
                </div>

                <div class="settings-field full-width">
                    <label>Contact Email</label>
                    <asp:TextBox ID="txtContactEmail" runat="server"
                        CssClass="settings-input"
                        TextMode="Email"
                        MaxLength="100"
                        placeholder="Enter contact email">
                    </asp:TextBox>
                </div>

            </div>
        </div>

        <!-- Registration Settings -->
        <div class="settings-card">

            <div class="settings-card-heading">
                <h2>Registration Settings</h2>
                <p>Control whether participants can register for events.</p>
            </div>

            <div class="registration-setting">

                <div>
                    <h3>Accept New Registrations</h3>
                    <p>Enable or disable new event registrations across the portal.</p>
                </div>

                <asp:CheckBox ID="chkRegistrationEnabled" runat="server"
                    CssClass="settings-checkbox"
                    Text="Enabled"
                    Checked="true" />

            </div>
        </div>

        <!-- Save -->
        <div class="settings-actions">

            <asp:Button ID="btnSaveSettings" runat="server"
                Text="Save Changes"
                CssClass="settings-save-btn"
                OnClick="btnSaveSettings_Click" />

        </div>

    </div>

</asp:Content>
