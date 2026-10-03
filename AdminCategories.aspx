
<%@ Page Title="Categories"
    Language="C#"
    MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminCategories.aspx.cs"
    Inherits="TechnoPlanet.AdminCategories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Categories
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
    Categories
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageStyles" runat="server">
    <link href="<%= ResolveUrl("~/content/admin-categories.css") %>" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="category-admin-page">

        <!-- Page Header -->
        <div class="category-admin-header">
            <div>
                <h2>Manage Categories</h2>
                <p>Create and organize event categories for TechnoPlanet.</p>
            </div>

            <asp:Button ID="btnAddNew" runat="server"
                Text="+ Add Category"
                CssClass="category-add-btn"
                OnClick="btnAddNew_Click" />
        </div>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="category-message" />

        <!-- Add/Edit Modal -->
        <asp:Panel ID="pnlForm" runat="server"
            Visible="false"
            CssClass="category-modal-overlay">

            <div class="category-modal-content">

                <h3>
                    <asp:Label ID="lblFormTitle" runat="server"
                        Text="Add Category" />
                </h3>

                <asp:HiddenField ID="hfCategoryID" runat="server" />

                <div class="category-field">
                    <label>Category Name</label>

                    <asp:TextBox ID="txtCategoryName" runat="server"
                        CssClass="category-input"
                        MaxLength="100"
                        placeholder="Enter category name" />

                    <asp:RequiredFieldValidator ID="rfvCategoryName"
                        runat="server"
                        ControlToValidate="txtCategoryName"
                        ErrorMessage="Category name is required."
                        ForeColor="Red"
                        ValidationGroup="CategoryForm" />
                </div>

                <div class="category-form-actions">

                    <asp:Button ID="btnSave" runat="server"
                        Text="Save Category"
                        CssClass="category-save-btn"
                        ValidationGroup="CategoryForm"
                        OnClick="btnSave_Click" />

                    <asp:Button ID="btnCancel" runat="server"
                        Text="Cancel"
                        CausesValidation="false"
                        CssClass="category-cancel-btn"
                        OnClick="btnCancel_Click" />

                </div>

            </div>
        </asp:Panel>

        <!-- Category Table -->
        <div class="category-table-card">

            <h3>All Categories</h3>

            <asp:GridView ID="gvCategories" runat="server"
                AutoGenerateColumns="false"
                CssClass="category-table"
                GridLines="None"
                DataKeyNames="CategoryID"
                EmptyDataText="No categories found."
                OnRowCommand="gvCategories_RowCommand">

                <Columns>

                    <asp:BoundField DataField="CategoryID"
                        HeaderText="ID" />

                    <asp:BoundField DataField="CategoryName"
                        HeaderText="Category Name" />

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>

                            <asp:LinkButton ID="btnEdit" runat="server"
                                Text="Edit"
                                CommandName="EditCategory"
                                CommandArgument='<%# Eval("CategoryID") %>'
                                CausesValidation="false"
                                CssClass="category-edit-btn" />

                            <asp:LinkButton ID="btnDelete" runat="server"
                                Text="Delete"
                                CommandName="DeleteCategory"
                                CommandArgument='<%# Eval("CategoryID") %>'
                                CausesValidation="false"
                                CssClass="category-delete-btn" />

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>