<%@ Page Title="Sponsors"
    Language="C#"
    MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminSponsors.aspx.cs"
    Inherits="TechnoPlanet.AdminSponsors" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Sponsors
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    Sponsors
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <link href="content/admin-sponsors.css" rel="stylesheet" />

    <div class="sponsor-page">

        <!-- Header -->
        <div class="sponsor-header">
            <div>
                <h2>Manage Sponsors</h2>
                <p>Add and manage organizations sponsoring TechnoPlanet.</p>
            </div>

            <asp:Button ID="btnAddNew" runat="server"
                Text="+ Add Sponsor"
                CssClass="sponsor-add-btn"
                OnClick="btnAddNew_Click" />
        </div>

        <!-- Add / Edit Modal -->
        <asp:Panel ID="pnlForm" runat="server"
            Visible="false"
            CssClass="sponsor-modal-overlay">

            <div class="sponsor-modal-content">

                <h3>
                    <asp:Label ID="lblFormTitle" runat="server"
                        Text="Add Sponsor" />
                </h3>

                <asp:HiddenField ID="hfSponsorID" runat="server" />

                <div class="sponsor-field">
                    <label>Sponsor Name</label>
                    <asp:TextBox ID="txtSponsorName" runat="server"
                        CssClass="sponsor-input"
                        MaxLength="150"
                        placeholder="Enter sponsor name" />

                    <asp:RequiredFieldValidator ID="rfvSponsorName" runat="server"
                        ControlToValidate="txtSponsorName"
                        ErrorMessage="Sponsor name is required."
                        ForeColor="Red"
                        ValidationGroup="SponsorForm" />
                </div>

                <div class="sponsor-field">
                    <label>Sponsor Type</label>
                    <asp:DropDownList ID="ddlSponsorType" runat="server"
                        CssClass="sponsor-input">
                        <asp:ListItem Value="">Select Sponsor Type</asp:ListItem>
                        <asp:ListItem>Title Sponsor</asp:ListItem>
                        <asp:ListItem>Platinum</asp:ListItem>
                        <asp:ListItem>Gold</asp:ListItem>
                        <asp:ListItem>Silver</asp:ListItem>
                        <asp:ListItem>Bronze</asp:ListItem>
                        <asp:ListItem>Partner</asp:ListItem>
                    </asp:DropDownList>

                    <asp:RequiredFieldValidator ID="rfvSponsorType" runat="server"
                        ControlToValidate="ddlSponsorType"
                        InitialValue=""
                        ErrorMessage="Please select a sponsor type."
                        ForeColor="Red"
                        ValidationGroup="SponsorForm" />
                </div>

                <div class="sponsor-field">
                    <label>Logo Path</label>
                    <asp:TextBox ID="txtLogoPath" runat="server"
                        CssClass="sponsor-input"
                        MaxLength="250"
                        placeholder="images/sponsors/logo.png" />
                </div>

                <div class="sponsor-field">
                    <label>Website URL</label>
                    <asp:TextBox ID="txtWebsiteURL" runat="server"
                        CssClass="sponsor-input"
                        MaxLength="250"
                        placeholder="https://example.com" />
                </div>

                <div class="sponsor-field">
                    <label>Description</label>
                    <asp:TextBox ID="txtDescription" runat="server"
                        TextMode="MultiLine"
                        Rows="3"
                        CssClass="sponsor-input"
                        MaxLength="500"
                        placeholder="Short sponsor description..." />
                </div>

                <div class="sponsor-checkbox-field">
                    <asp:CheckBox ID="chkIsActive" runat="server"
                        Text="Active Sponsor"
                        Checked="true" />
                </div>

                <div class="sponsor-form-actions">

                    <asp:Button ID="btnSave" runat="server"
                        Text="Save Sponsor"
                        CssClass="sponsor-save-btn"
                        ValidationGroup="SponsorForm"
                        OnClick="btnSave_Click" />

                    <asp:Button ID="btnCancel" runat="server"
                        Text="Cancel"
                        CausesValidation="false"
                        CssClass="sponsor-cancel-btn"
                        OnClick="btnCancel_Click" />

                </div>

            </div>
        </asp:Panel>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="sponsor-message" />

        <!-- Sponsors Table -->
        <div class="sponsor-table-card">

            <h3>All Sponsors</h3>

            <asp:GridView ID="gvSponsors" runat="server"
                AutoGenerateColumns="false"
                CssClass="sponsor-table"
                GridLines="None"
                DataKeyNames="SponsorID"
                EmptyDataText="No sponsors found."
                OnRowCommand="gvSponsors_RowCommand">

                <Columns>

                    <asp:BoundField DataField="SponsorID"
                        HeaderText="ID" />

                    <asp:BoundField DataField="SponsorName"
                        HeaderText="Sponsor Name" />

                    <asp:BoundField DataField="SponsorType"
                        HeaderText="Sponsor Type" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# Convert.ToBoolean(Eval("IsActive"))
                                ? "Active" : "Inactive" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>

                            <asp:LinkButton ID="btnEdit" runat="server"
                                Text="Edit"
                                CommandName="EditSponsor"
                                CommandArgument='<%# Eval("SponsorID") %>'
                                CausesValidation="false"
                                CssClass="sponsor-action-btn" />

                            <asp:LinkButton ID="btnToggle" runat="server"
                                Text='<%# Convert.ToBoolean(Eval("IsActive"))
                                    ? "Deactivate" : "Activate" %>'
                                CommandName="ToggleStatus"
                                CommandArgument='<%# Eval("SponsorID") %>'
                                CausesValidation="false"
                                CssClass="sponsor-action-btn" />

                            <asp:LinkButton ID="btnDelete" runat="server"
                                Text="Delete"
                                CommandName="DeleteSponsor"
                                CommandArgument='<%# Eval("SponsorID") %>'
                                CausesValidation="false"
                                CssClass="sponsor-delete-btn" />

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>
