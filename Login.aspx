<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="TechnoPlanet.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login | TechnoPlanet</title>

    <!-- Google Fonts -->
    <link rel="stylesheet"
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@500;600;700&display=swap" />

    <!-- Font Awesome -->
    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />

    <!-- Login CSS -->
    <link href="content/login.css" rel="stylesheet" />
</head>

<body>
    <form id="form1" runat="server">
        <main class="login-page">
            <div class="login-container">
                <!-- Brand Section -->
                <div class="brand">
                    <div class="brand-logo">
                        <img src="images/technoplanet-logo.png"
                            alt="TechnoPlanet Logo"
                            class="brand-image" />
                    </div>
                    <p class="brand-subtitle">Sign in to your account</p>
                </div>

                <!-- Login Card -->
                <div class="login-card">
                    <h1>Welcome Back</h1>
                    <p class="card-description">Enter your credentials to continue.</p>

                    <!-- Login Message -->
                    <asp:Label
                        ID="lblMessage"
                        runat="server"
                        CssClass="login-message"
                        Visible="false">
                    </asp:Label>

                    <!-- Role Selector -->
                    <div class="role-selector">
                        <asp:RadioButtonList
                            ID="rblLoginRole"
                            runat="server"
                            RepeatDirection="Horizontal"
                            RepeatLayout="Flow"
                            CssClass="role-options"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="rblLoginRole_SelectedIndexChanged">
                            <asp:ListItem Text="Participant" Value="Student" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
                        </asp:RadioButtonList>
                    </div>

                    <!-- Email Field -->
                    <div class="form-group">
                        <asp:Label ID="lblEmail" AssociatedControlID="txtEmail" runat="server">
                            Email Address
                        </asp:Label>
                        <asp:TextBox
                            ID="txtEmail"
                            runat="server"
                            TextMode="Email"
                            CssClass="form-control"
                            placeholder="Enter your email"
                            MaxLength="100">
                        </asp:TextBox>
                        <asp:RequiredFieldValidator
                            ID="rfvEmail"
                            runat="server"
                            ControlToValidate="txtEmail"
                            ValidationGroup="Login"
                            ErrorMessage="Email is required."
                            CssClass="field-error"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Password Field -->
                    <div class="form-group">
                        <div class="password-heading">
                            <asp:Label ID="lblPassword" AssociatedControlID="txtPassword" runat="server">
                                Password
                            </asp:Label>

                            <asp:Panel ID="pnlForgotPassword" runat="server" CssClass="forgot-password">
                                <a href="javascript:void(0);" onclick="openForgotModal()">Forgot Password?</a>
                            </asp:Panel>
                        </div>

                        <asp:TextBox
                            ID="txtPassword"
                            runat="server"
                            TextMode="Password"
                            CssClass="form-control"
                            placeholder="Enter your password"
                            MaxLength="100">
                        </asp:TextBox>
                        <asp:RequiredFieldValidator
                            ID="rfvPassword"
                            runat="server"
                            ControlToValidate="txtPassword"
                            ValidationGroup="Login"
                            ErrorMessage="Password is required."
                            CssClass="field-error"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <!-- Sign In Button -->
                    <asp:Button
                        ID="btnLogin"
                        runat="server"
                        Text="Sign In"
                        CssClass="login-button"
                        ValidationGroup="Login"
                        OnClick="btnLogin_Click" />

                    <!-- Registration Link -->
                    <asp:Panel ID="pnlRegisterPrompt" runat="server" CssClass="register-prompt">
                        Don't have an account?
                        <a href="UserRegister.aspx">Register here</a>
                    </asp:Panel>
                </div>

                <!-- Back to Website -->
                <a href="default.aspx" class="back-link">
                    <i class="fa-solid fa-arrow-left"></i>
                    Back to Website
                </a>
            </div>
        </main>

        <!-- Forgot Password Modal -->
        <div id="forgotPasswordModal" class="modal-overlay">
            <div class="modal-card">
                <div class="modal-header">
                    <h2>Reset Password</h2>
                    <button type="button" class="close-modal" onclick="closeForgotModal()">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>

                <p class="modal-subtitle">
                    Enter your registered participant email and choose a new password.
                </p>

                <asp:Label
                    ID="lblResetMessage"
                    runat="server"
                    CssClass="modal-message"
                    Visible="false">
                </asp:Label>

                <!-- Registered Email -->
                <div class="form-group">
                    <asp:Label AssociatedControlID="txtResetEmail" runat="server">
                        Registered Email Address
                    </asp:Label>
                    <asp:TextBox
                        ID="txtResetEmail"
                        runat="server"
                        TextMode="Email"
                        CssClass="form-control"
                        placeholder="Enter your registered email"
                        MaxLength="100">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator
                        ID="rfvResetEmail"
                        runat="server"
                        ControlToValidate="txtResetEmail"
                        ValidationGroup="ForgotPassword"
                        ErrorMessage="Email is required."
                        CssClass="field-error"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>

                <!-- New Password -->
                <div class="form-group">
                    <asp:Label AssociatedControlID="txtNewPassword" runat="server">
                        New Password
                    </asp:Label>
                    <asp:TextBox
                        ID="txtNewPassword"
                        runat="server"
                        TextMode="Password"
                        CssClass="form-control"
                        placeholder="Enter new password"
                        MaxLength="100">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator
                        ID="rfvNewPassword"
                        runat="server"
                        ControlToValidate="txtNewPassword"
                        ValidationGroup="ForgotPassword"
                        ErrorMessage="New password is required."
                        CssClass="field-error"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>

                <!-- Confirm Password -->
                <div class="form-group">
                    <asp:Label AssociatedControlID="txtConfirmPassword" runat="server">
                        Confirm New Password
                    </asp:Label>
                    <asp:TextBox
                        ID="txtConfirmPassword"
                        runat="server"
                        TextMode="Password"
                        CssClass="form-control"
                        placeholder="Re-enter new password"
                        MaxLength="100">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator
                        ID="rfvConfirmPassword"
                        runat="server"
                        ControlToValidate="txtConfirmPassword"
                        ValidationGroup="ForgotPassword"
                        ErrorMessage="Please confirm your password."
                        CssClass="field-error"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:CompareValidator
                        ID="cvConfirmPassword"
                        runat="server"
                        ControlToValidate="txtConfirmPassword"
                        ControlToCompare="txtNewPassword"
                        ValidationGroup="ForgotPassword"
                        ErrorMessage="Passwords do not match."
                        CssClass="field-error"
                        Display="Dynamic">
                    </asp:CompareValidator>
                </div>

                <div class="modal-actions">
                    <button type="button" class="btn-cancel" onclick="closeForgotModal()">Cancel</button>
                    <asp:Button
                        ID="btnResetPassword"
                        runat="server"
                        Text="Update Password"
                        CssClass="login-button"
                        ValidationGroup="ForgotPassword"
                        OnClick="btnResetPassword_Click" />
                </div>
            </div>
        </div>

        <script>
            function openForgotModal() {
                // Pre-fill email if user already typed it in login box
                var loginEmail = document.getElementById('<%= txtEmail.ClientID %>').value;
                var resetEmail = document.getElementById('<%= txtResetEmail.ClientID %>');
                if (loginEmail && !resetEmail.value) {
                    resetEmail.value = loginEmail;
                }
                document.getElementById('forgotPasswordModal').classList.add('active');
            }

            function closeForgotModal() {
                document.getElementById('forgotPasswordModal').classList.remove('active');
            }

            // Close modal when clicking outside the card
            window.onclick = function (event) {
                var modal = document.getElementById('forgotPasswordModal');
                if (event.target === modal) {
                    closeForgotModal();
                }
            };
        </script>
    </form>
</body>
</html>