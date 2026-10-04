
<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/User/Participant.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="TechnoPlanet.User.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Profile | TechnoPlanet
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageStyles" runat="server">

    <link href="participant.css" rel="stylesheet" />

    <style>
        .profile-header {
            margin-bottom: 28px;
        }

        .profile-header h2 {
            font-size: 26px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .profile-header p {
            color: #64748b;
            margin: 0;
        }

        .profile-card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 30px;
            max-width: 850px;
            box-shadow: 0 4px 15px rgba(15, 23, 42, .04);
        }

        .profile-top {
            display: flex;
            align-items: center;
            gap: 18px;
            padding-bottom: 25px;
            margin-bottom: 25px;
            border-bottom: 1px solid #e2e8f0;
        }

        .profile-avatar {
            width: 68px;
            height: 68px;
            border-radius: 50%;
            background: #eef4df;
            color: #648b26;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
            font-weight: 700;
            flex-shrink: 0;
        }

        .profile-top h3 {
            font-size: 20px;
            font-weight: 700;
            color: #1e293b;
            margin: 0 0 5px;
        }

        .profile-top p {
            color: #64748b;
            margin: 0;
            font-size: 14px;
        }

        .profile-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .profile-field {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .profile-field label {
            color: #475569;
            font-size: 13px;
            font-weight: 600;
        }

        .profile-input {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 9px;
            color: #334155;
            font-size: 14px;
            background: #fff;
            box-sizing: border-box;
            outline: none;
        }

        .profile-input:focus {
            border-color: #6366f1;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, .10);
        }

        .profile-input[readonly] {
            background: #f8fafc;
            color: #64748b;
            cursor: not-allowed;
        }

        .profile-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 28px;
            padding-top: 22px;
            border-top: 1px solid #e2e8f0;
        }

        .profile-btn {
            padding: 11px 20px;
            border: none;
            border-radius: 9px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-save {
            background: #4f46e5;
            color: #fff;
        }

        .btn-save:hover {
            background: #4338ca;
        }

        .btn-cancel {
            background: #f1f5f9;
            color: #475569;
        }

        .profile-message {
            display: block;
            margin-bottom: 18px;
            font-size: 14px;
            font-weight: 600;
        }

        .profile-error {
            color: #dc2626;
        }

        .profile-success {
            color: #15803d;
        }

        .validation-error {
            color: #dc2626;
            font-size: 12px;
        }

        @media (max-width: 650px) {
            .profile-card {
                padding: 20px;
            }

            .profile-grid {
                grid-template-columns: 1fr;
            }

            .profile-actions {
                flex-direction: column-reverse;
            }

            .profile-btn {
                width: 100%;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="HeaderTitle" runat="server">
    My Profile
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="profile-header">
        <h2>My Profile</h2>
        <p>Manage your personal and academic information.</p>
    </div>

    <asp:Label ID="lblMessage" runat="server"
        Visible="false"
        CssClass="profile-message" />

    <asp:Panel ID="pnlProfile" runat="server"
        CssClass="profile-card">

        <div class="profile-top">

            <div class="profile-avatar">
                <asp:Label ID="lblInitials" runat="server" Text="U" />
            </div>

            <div>
                <h3>
                    <asp:Label ID="lblDisplayName" runat="server" />
                </h3>

                <p>TechnoPlanet Participant</p>
            </div>

        </div>

        <div class="profile-grid">

            <div class="profile-field">
                <label>Full Name</label>

                <asp:TextBox ID="txtFullName" runat="server"
                    CssClass="profile-input" MaxLength="100" />

                <asp:RequiredFieldValidator
                    ID="rfvName" runat="server"
                    ControlToValidate="txtFullName"
                    ErrorMessage="Full name is required."
                    CssClass="validation-error"
                    ValidationGroup="ProfileGroup"
                    Display="Dynamic" />
            </div>

            <div class="profile-field">
                <label>Enrollment Number</label>

                <asp:TextBox ID="txtEnrollment" runat="server"
                    CssClass="profile-input" ReadOnly="true" />
            </div>

            <div class="profile-field">
                <label>Email Address</label>

                <asp:TextBox ID="txtEmail" runat="server"
                    CssClass="profile-input"
                    TextMode="Email" MaxLength="100" />

                <asp:RequiredFieldValidator
                    ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email is required."
                    CssClass="validation-error"
                    ValidationGroup="ProfileGroup"
                    Display="Dynamic" />

                <asp:RegularExpressionValidator
                    ID="revEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Enter a valid email address."
                    CssClass="validation-error"
                    ValidationGroup="ProfileGroup"
                    Display="Dynamic" />
            </div>

            <div class="profile-field">
                <label>Phone Number</label>

                <asp:TextBox ID="txtPhone" runat="server"
                    CssClass="profile-input" MaxLength="15" />

                <asp:RequiredFieldValidator
                    ID="rfvPhone" runat="server"
                    ControlToValidate="txtPhone"
                    ErrorMessage="Phone number is required."
                    CssClass="validation-error"
                    ValidationGroup="ProfileGroup"
                    Display="Dynamic" />
            </div>

            <div class="profile-field">
                <label>College Name</label>

                <asp:TextBox ID="txtCollege" runat="server"
                    CssClass="profile-input" MaxLength="150" />

                <asp:RequiredFieldValidator
                    ID="rfvCollege" runat="server"
                    ControlToValidate="txtCollege"
                    ErrorMessage="College name is required."
                    CssClass="validation-error"
                    ValidationGroup="ProfileGroup"
                    Display="Dynamic" />
            </div>

            <div class="profile-field">
                <label>Branch</label>

                <asp:TextBox ID="txtBranch" runat="server"
                    CssClass="profile-input" MaxLength="100" />
            </div>

            <div class="profile-field">
                <label>Current Year</label>

                <asp:TextBox ID="txtCurrentYear" runat="server"
                    CssClass="profile-input" MaxLength="20" />
            </div>

        </div>

        <div class="profile-actions">

            <asp:Button ID="btnCancel" runat="server"
                Text="Reset Changes"
                CssClass="profile-btn btn-cancel"
                CausesValidation="false"
                OnClick="btnCancel_Click" />

            <asp:Button ID="btnSave" runat="server"
                Text="Save Changes"
                CssClass="profile-btn btn-save"
                ValidationGroup="ProfileGroup"
                OnClick="btnSave_Click" />

        </div>

    </asp:Panel>

</asp:Content>