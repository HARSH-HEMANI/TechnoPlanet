<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="UserRegister.aspx.cs"
    Inherits="TechnoPlanet.UserRegister" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register | TechnoPlanet</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@500;600;700&display=swap"
        rel="stylesheet" />

    <link href="content/registration-auth.css" rel="stylesheet" />
</head>

<body>
    <form id="form1" runat="server">

        <div class="auth-container">
            <div class="auth-card">

                <div class="brand">
                    <div class="brand-logo">
                        <img src="images/technoplanet-logo.png"
                            alt="TechnoPlanet Logo" />
                    </div>

                    <p class="brand-subtitle">Sign up to your account</p>

                    <asp:Label ID="lblStepTitle" runat="server"
                        CssClass="step-title"
                        Text="Step 1 of 2 — Personal Information" />
                </div>

                <asp:MultiView ID="mvRegistration" runat="server"
                    ActiveViewIndex="0">

                    <!-- STEP 1: PERSONAL INFORMATION -->
                    <asp:View ID="viewPersonal" runat="server">

                        <div class="form-group">
                            <label>Full Name *</label>
                            <asp:TextBox ID="txtFullName" runat="server"
                                CssClass="form-control"
                                placeholder="Enter full name" />

                            <asp:RequiredFieldValidator ID="rfvFullName"
                                runat="server"
                                ControlToValidate="txtFullName"
                                ErrorMessage="Full name is required."
                                CssClass="error"
                                ValidationGroup="Personal" />
                        </div>

                        <div class="form-group">
                            <label>Enrollment Number *</label>
                            <asp:TextBox ID="txtEnrollmentNo" runat="server"
                                CssClass="form-control"
                                MaxLength="30"
                                placeholder="Enter your enrollment number" />

                            <asp:RequiredFieldValidator ID="rfvEnrollmentNo"
                                runat="server"
                                ControlToValidate="txtEnrollmentNo"
                                ErrorMessage="Enrollment number is required."
                                CssClass="error"
                                ValidationGroup="Personal" />
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Email Address *</label>
                                <asp:TextBox ID="txtEmail" runat="server"
                                    CssClass="form-control"
                                    TextMode="Email"
                                    placeholder="Enter your email" />

                                <asp:RequiredFieldValidator ID="rfvEmail"
                                    runat="server"
                                    ControlToValidate="txtEmail"
                                    ErrorMessage="Email is required."
                                    CssClass="error"
                                    ValidationGroup="Personal" />

                                <asp:RegularExpressionValidator ID="revEmail"
                                    runat="server"
                                    ControlToValidate="txtEmail"
                                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                                    ErrorMessage="Enter a valid email."
                                    CssClass="error"
                                    ValidationGroup="Personal" />
                            </div>

                            <div class="form-group">
                                <label>Phone Number *</label>
                                <asp:TextBox ID="txtPhone" runat="server"
                                    CssClass="form-control"
                                    MaxLength="15"
                                    placeholder="Enter your mobile no." />

                                <asp:RequiredFieldValidator ID="rfvPhone"
                                    runat="server"
                                    ControlToValidate="txtPhone"
                                    ErrorMessage="Phone number is required."
                                    CssClass="error"
                                    ValidationGroup="Personal" />
                            </div>
                        </div>

                        <div class="form-group">
                            <label>College Name *</label>
                            <asp:TextBox ID="txtCollege" runat="server"
                                CssClass="form-control"
                                placeholder="Enter college name" />

                            <asp:RequiredFieldValidator ID="rfvCollege"
                                runat="server"
                                ControlToValidate="txtCollege"
                                ErrorMessage="College name is required."
                                CssClass="error"
                                ValidationGroup="Personal" />
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Branch *</label>
                                <asp:DropDownList ID="ddlBranch" runat="server"
                                    CssClass="form-control">
                                    <asp:ListItem Text="Select" Value="" />
                                    <asp:ListItem Text="Computer Engineering" Value="Computer Engineering" />
                                    <asp:ListItem Text="Information Technology" Value="Information Technology" />
                                    <asp:ListItem Text="Mechanical Engineering" Value="Mechanical Engineering" />
                                    <asp:ListItem Text="Civil Engineering" Value="Civil Engineering" />
                                    <asp:ListItem Text="Electrical Engineering" Value="Electrical Engineering" />
                                    <asp:ListItem Text="Other" Value="Other" />
                                </asp:DropDownList>

                                <asp:RequiredFieldValidator ID="rfvBranch"
                                    runat="server"
                                    ControlToValidate="ddlBranch"
                                    InitialValue=""
                                    ErrorMessage="Select your branch."
                                    CssClass="error"
                                    ValidationGroup="Personal" />
                            </div>

                            <div class="form-group">
                                <label>Current Year *</label>
                                <asp:DropDownList ID="ddlCurrentYear" runat="server"
                                    CssClass="form-control">
                                    <asp:ListItem Text="Select" Value="" />
                                    <asp:ListItem Text="1st Year" Value="1st Year" />
                                    <asp:ListItem Text="2nd Year" Value="2nd Year" />
                                    <asp:ListItem Text="3rd Year" Value="3rd Year" />
                                    <asp:ListItem Text="4th Year" Value="4th Year" />
                                </asp:DropDownList>

                                <asp:RequiredFieldValidator ID="rfvYear"
                                    runat="server"
                                    ControlToValidate="ddlCurrentYear"
                                    InitialValue=""
                                    ErrorMessage="Select your current year."
                                    CssClass="error"
                                    ValidationGroup="Personal" />
                            </div>
                        </div>

                        <asp:Button ID="btnNext" runat="server"
                            Text="Next →"
                            CssClass="primary-btn"
                            ValidationGroup="Personal"
                            OnClick="btnNext_Click" />

                    </asp:View>

                    <!-- STEP 2: ACCOUNT SETUP -->
                    <asp:View ID="viewAccount" runat="server">

                        <div class="account-form">

                            <div class="form-group">
                                <label>Create Password *</label>
                                <asp:TextBox ID="txtPassword" runat="server"
                                    TextMode="Password"
                                    CssClass="form-control"
                                    placeholder="Minimum 8 characters" />

                                <asp:RequiredFieldValidator ID="rfvPassword"
                                    runat="server"
                                    ControlToValidate="txtPassword"
                                    ErrorMessage="Password is required."
                                    CssClass="error"
                                    ValidationGroup="Account" />

                                <asp:RegularExpressionValidator ID="revPassword"
                                    runat="server"
                                    ControlToValidate="txtPassword"
                                    ValidationExpression="^.{8,}$"
                                    ErrorMessage="Password must contain at least 8 characters."
                                    CssClass="error"
                                    ValidationGroup="Account" />
                            </div>

                            <div class="form-group">
                                <label>Confirm Password *</label>
                                <asp:TextBox ID="txtConfirmPassword" runat="server"
                                    TextMode="Password"
                                    CssClass="form-control"
                                    placeholder="Re-enter password" />

                                <asp:RequiredFieldValidator ID="rfvConfirmPassword"
                                    runat="server"
                                    ControlToValidate="txtConfirmPassword"
                                    ErrorMessage="Please confirm your password."
                                    CssClass="error"
                                    ValidationGroup="Account" />

                                <asp:CompareValidator ID="cvPassword"
                                    runat="server"
                                    ControlToValidate="txtConfirmPassword"
                                    ControlToCompare="txtPassword"
                                    ErrorMessage="Passwords do not match."
                                    CssClass="error"
                                    ValidationGroup="Account" />
                            </div>



                            <asp:Label ID="lblMessage" runat="server"
                                CssClass="message" />

                            <div class="button-row">
                                <asp:Button ID="btnBack" runat="server"
                                    Text="← Back"
                                    CssClass="secondary-btn"
                                    CausesValidation="false"
                                    OnClick="btnBack_Click" />

                                <asp:Button ID="btnCreateAccount" runat="server"
                                    Text="Create Account"
                                    CssClass="primary-btn"
                                    ValidationGroup="Account"
                                    OnClick="btnCreateAccount_Click" />
                            </div>

                        </div>

                    </asp:View>

                </asp:MultiView>

                <div class="auth-footer">
                    Already have an account?
               
                    <a href="Login.aspx">Sign in</a>
                </div>

                <a href="default.aspx" class="back-link">← Back to Website
            </a>

            </div>
        </div>

    </form>
</body>
</html>
