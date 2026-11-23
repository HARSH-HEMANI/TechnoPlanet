<%@ Page Title="Event Registration"
    Language="C#"
    MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="RegisterEvent.aspx.cs"
    Inherits="TechnoPlanet.RegisterEvent" %>

<asp:Content ID="TitleContent"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Event Registration | TechnoPlanet
</asp:Content>

<asp:Content ID="PageStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">

    <link href="<%= ResolveUrl("~/content/registration.css") %>"
        rel="stylesheet" />

</asp:Content>


<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <section class="registration-page">

        <div class="registration-header">
            <h1>Event Registration</h1>
            <p>Register for your selected TechnoPlanet event.</p>
        </div>

        <div class="registration-container">

            <!-- Selected Event -->
            <div class="selected-event-card">

                <h2>Selected Event</h2>

                <h3>
                    <asp:Label ID="lblSelectedEvent"
                        runat="server"
                        Text="Loading event..." />
                </h3>

                <p>
                    Participation:
                   
                    <asp:Label ID="lblParticipationType"
                        runat="server" />
                </p>

            </div>

            <!-- Registration Form -->
            <div class="registration-form-card">

                <h2>Participant Details</h2>

                <asp:Label ID="lblServerMessage"
                    runat="server"
                    Visible="false"
                    CssClass="field-error" />

                <asp:ValidationSummary ID="vsRegistration"
                    runat="server"
                    ValidationGroup="Registration"
                    CssClass="validation-summary"
                    HeaderText="Please correct the following errors:" />

                <div class="form-group">
                    <label>Full Name</label>

                    <asp:TextBox ID="txtStudentName"
                        runat="server"
                        CssClass="form-control"
                        MaxLength="100"
                        placeholder="Enter your full name" />

                    <asp:RequiredFieldValidator
                        ID="rfvStudentName"
                        runat="server"
                        ControlToValidate="txtStudentName"
                        ErrorMessage="Full name is required."
                        ValidationGroup="Registration"
                        CssClass="field-error"
                        Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Enrollment Number</label>

                    <asp:TextBox ID="txtEnrollmentNo"
                        runat="server"
                        CssClass="form-control"
                        MaxLength="30"
                        placeholder="Enter enrollment number" />

                    <asp:RequiredFieldValidator
                        ID="rfvEnrollment"
                        runat="server"
                        ControlToValidate="txtEnrollmentNo"
                        ErrorMessage="Enrollment number is required."
                        ValidationGroup="Registration"
                        CssClass="field-error"
                        Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Email Address</label>

                    <asp:TextBox ID="txtEmail"
                        runat="server"
                        CssClass="form-control"
                        TextMode="Email"
                        MaxLength="100"
                        placeholder="Enter email address" />

                    <asp:RequiredFieldValidator
                        ID="rfvEmail"
                        runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required."
                        ValidationGroup="Registration"
                        CssClass="field-error"
                        Display="Dynamic" />

                    <asp:RegularExpressionValidator
                        ID="revEmail"
                        runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                        ErrorMessage="Enter a valid email address."
                        ValidationGroup="Registration"
                        CssClass="field-error"
                        Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Phone Number</label>

                    <asp:TextBox ID="txtPhone"
                        runat="server"
                        CssClass="form-control"
                        TextMode="Phone"
                        MaxLength="15"
                        placeholder="Enter phone number" />

                    <asp:RequiredFieldValidator
                        ID="rfvPhone"
                        runat="server"
                        ControlToValidate="txtPhone"
                        ErrorMessage="Phone number is required."
                        ValidationGroup="Registration"
                        CssClass="field-error"
                        Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>College Name</label>

                    <asp:TextBox ID="txtCollegeName"
                        runat="server"
                        CssClass="form-control"
                        MaxLength="150"
                        placeholder="Enter college name" />

                    <asp:RequiredFieldValidator
                        ID="rfvCollege"
                        runat="server"
                        ControlToValidate="txtCollegeName"
                        ErrorMessage="College name is required."
                        ValidationGroup="Registration"
                        CssClass="field-error"
                        Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Team Name (For Team Events)</label>

                    <asp:TextBox ID="txtTeamName"
                        runat="server"
                        CssClass="form-control"
                        MaxLength="100"
                        placeholder="Enter team name" />
                </div>

                <!-- Additional Team Members -->

                <asp:Panel ID="pnlMember2" runat="server" Visible="false">
                    <h3>Team Member 2</h3>

                    <div class="form-group">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtMember2Name" runat="server"
                            CssClass="form-control" MaxLength="100" />
                    </div>

                    <div class="form-group">
                        <label>Enrollment Number</label>
                        <asp:TextBox ID="txtMember2Enrollment" runat="server"
                            CssClass="form-control" MaxLength="30" />
                    </div>

                    <div class="form-group">
                        <label>Email</label>
                        <asp:TextBox ID="txtMember2Email" runat="server"
                            CssClass="form-control" MaxLength="100" />
                    </div>

                    <div class="form-group">
                        <label>Phone</label>
                        <asp:TextBox ID="txtMember2Phone" runat="server"
                            CssClass="form-control" MaxLength="15" />
                    </div>

                    <div class="form-group">
                        <label>College</label>
                        <asp:TextBox ID="txtMember2College" runat="server"
                            CssClass="form-control" MaxLength="150" />
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlMember3" runat="server" Visible="false">
                    <h3>Team Member 3</h3>

                    <div class="form-group">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtMember3Name" runat="server"
                            CssClass="form-control" MaxLength="100" />
                    </div>

                    <div class="form-group">
                        <label>Enrollment Number</label>
                        <asp:TextBox ID="txtMember3Enrollment" runat="server"
                            CssClass="form-control" MaxLength="30" />
                    </div>

                    <div class="form-group">
                        <label>Email</label>
                        <asp:TextBox ID="txtMember3Email" runat="server"
                            CssClass="form-control" MaxLength="100" />
                    </div>

                    <div class="form-group">
                        <label>Phone</label>
                        <asp:TextBox ID="txtMember3Phone" runat="server"
                            CssClass="form-control" MaxLength="15" />
                    </div>

                    <div class="form-group">
                        <label>College</label>
                        <asp:TextBox ID="txtMember3College" runat="server"
                            CssClass="form-control" MaxLength="150" />
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlMember4" runat="server" Visible="false">
                    <h3>Team Member 4</h3>

                    <div class="form-group">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtMember4Name" runat="server"
                            CssClass="form-control" MaxLength="100" />
                    </div>

                    <div class="form-group">
                        <label>Enrollment Number</label>
                        <asp:TextBox ID="txtMember4Enrollment" runat="server"
                            CssClass="form-control" MaxLength="30" />
                    </div>

                    <div class="form-group">
                        <label>Email</label>
                        <asp:TextBox ID="txtMember4Email" runat="server"
                            CssClass="form-control" MaxLength="100" />
                    </div>

                    <div class="form-group">
                        <label>Phone</label>
                        <asp:TextBox ID="txtMember4Phone" runat="server"
                            CssClass="form-control" MaxLength="15" />
                    </div>

                    <div class="form-group">
                        <label>College</label>
                        <asp:TextBox ID="txtMember4College" runat="server"
                            CssClass="form-control" MaxLength="150" />
                    </div>
                </asp:Panel>

                <div class="registration-actions">

                    <asp:HyperLink ID="lnkBackRegistration"
                        runat="server"
                        NavigateUrl="~/Events.aspx"
                        CssClass="back-registration-btn">
                        <i class="fa-solid fa-arrow-left"></i>
                        Back
                    </asp:HyperLink>

                    <asp:Button ID="btnSubmitRegistration"
                        runat="server"
                        Text="Submit Registration"
                        CssClass="submit-registration-btn"
                        ValidationGroup="Registration"
                        OnClick="btnSubmitRegistration_Click" />

                </div>

            </div>

        </div>

    </section>

    <!-- Registration Success Modal -->
    <asp:Panel ID="pnlSuccessModal" runat="server"
        CssClass="success-overlay"
        Visible="false">

        <div class="success-modal">

            <!-- Header -->
            <div class="success-header">
                <div>
                    <h2>Registration Complete</h2>

                    <div class="event-heading">
                        <asp:Label ID="lblSuccessCategory"
                            runat="server"
                            CssClass="event-category" />

                        <asp:Label ID="lblSuccessHeaderEvent"
                            runat="server"
                            CssClass="event-header-name" />
                    </div>
                </div>

                <asp:HyperLink ID="lnkModalClose"
                    runat="server"
                    NavigateUrl="~/Events.aspx"
                    CssClass="close-modal"
                    aria-label="Close">
                    <i class="fa-solid fa-xmark"></i>
                </asp:HyperLink>
            </div>

            <!-- Success Content -->
            <div class="success-content">

                <div class="success-check">
                    <i class="fa-solid fa-check"></i>
                </div>

                <h1>You're Registered!</h1>

                <p class="success-description">
                    Your spot for
               
                <strong>
                    <asp:Label ID="lblSuccessMessageEvent"
                        runat="server" />
                </strong>
                    is confirmed. Show your Registration ID at the event venue.
           
                </p>

                <!-- Registration ID -->
                <div class="registration-id-card">
                    <span>REGISTRATION ID</span>

                    <asp:Label ID="lblSuccessRegistrationID"
                        runat="server"
                        CssClass="registration-id" />
                </div>

                <!-- Event Details -->
                <div class="event-details-grid">

                    <div class="detail-item">
                        <span>EVENT</span>
                        <strong>
                            <asp:Label ID="lblSuccessEventName"
                                runat="server" />
                        </strong>
                    </div>

                    <div class="detail-item">
                        <span>DATE</span>
                        <strong>
                            <asp:Label ID="lblSuccessEventDate"
                                runat="server" />
                        </strong>
                    </div>

                    <div class="detail-item">
                        <span>VENUE</span>
                        <strong>
                            <asp:Label ID="lblSuccessVenue"
                                runat="server" />
                        </strong>
                    </div>

                    <div class="detail-item">
                        <span>REGISTRATION FEE</span>
                        <strong>
                            <asp:Label ID="lblSuccessFee"
                                runat="server" />
                        </strong>
                    </div>

                </div>

                <asp:HyperLink ID="lnkModalDone"
                    runat="server"
                    NavigateUrl="~/Events.aspx"
                    CssClass="done-button">
                    Done
                </asp:HyperLink>

            </div>

        </div>

    </asp:Panel>
</asp:Content>