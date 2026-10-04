<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="TechnoPlanet.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">

    <meta charset="utf-8" />

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0" />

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

                    <p class="brand-subtitle">
                        Sign in to your account
   
                    </p>

                </div>

                <!-- Login Card -->
                <div class="login-card">

                    <h1>Welcome Back</h1>

                    <p class="card-description">
                        Enter your credentials to continue.
                   
                    </p>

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

                            <asp:ListItem
                                Text="Participant"
                                Value="Student"
                                Selected="True">
                            </asp:ListItem>

                            <asp:ListItem
                                Text="Admin"
                                Value="Admin">
                            </asp:ListItem>

                        </asp:RadioButtonList>

                    </div>

                    <!-- Email Field -->
                    <div class="form-group">

                        <asp:Label
                            ID="lblEmail"
                            AssociatedControlID="txtEmail"
                            runat="server">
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

                            <asp:Label
                                ID="lblPassword"
                                AssociatedControlID="txtPassword"
                                runat="server">
                                Password
                            </asp:Label>

                            <asp:Panel
                                ID="pnlForgotPassword"
                                runat="server"
                                CssClass="forgot-password">

                                <a href="ForgotPassword.aspx">Forgot Password?</a>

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
                    <asp:Panel
                        ID="pnlRegisterPrompt"
                        runat="server"
                        CssClass="register-prompt">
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

    </form>

</body>
</html>
