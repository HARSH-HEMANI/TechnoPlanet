
<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="TechnoPlanet.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Contact Us | TechnoPlanet
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageStyles" runat="server">
    <link href="<%= ResolveUrl("~/content/contact.css") %>" rel="stylesheet" />
</asp:Content>


<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <section class="contact-hero">
        <span class="contact-tag">Contact Us</span>
        <h1>Get in Touch</h1>
        <p>
            Have questions or need assistance? Reach out to the TechnoPlanet team
            and we will get back to you within 24 hours.
        </p>
    </section>

    <div class="contact-container">

        <!-- CONTACT FORM -->

        <div class="contact-form-card">

            <h3>Send us a Message</h3>

            <asp:Label ID="lblMessage" runat="server"
                CssClass="contact-feedback"
                Visible="false" />

            <div class="contact-form-grid">

                <div class="form-group">
                    <label>Full Name *</label>
                    <asp:TextBox ID="txtName" runat="server"
                        CssClass="contact-input"
                        MaxLength="100"
                        placeholder="Enter your name" />

                    <asp:RequiredFieldValidator ID="rfvName" runat="server"
                        ControlToValidate="txtName"
                        ErrorMessage="Name is required."
                        CssClass="field-error"
                        Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Email Address *</label>
                    <asp:TextBox ID="txtEmail" runat="server"
                        CssClass="contact-input"
                        TextMode="Email"
                        MaxLength="100"
                        placeholder="Enter your email" />

                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required."
                        CssClass="field-error"
                        Display="Dynamic" />

                    <asp:RegularExpressionValidator ID="revEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                        ErrorMessage="Enter a valid email address."
                        CssClass="field-error"
                        Display="Dynamic" />
                </div>

            </div>

            <div class="form-group">
                <label>Subject *</label>

                <asp:DropDownList ID="ddlSubject" runat="server"
                    CssClass="contact-input">
                    <asp:ListItem Text="Select a subject" Value="" />
                    <asp:ListItem Text="Event Registration" Value="Event Registration" />
                    <asp:ListItem Text="Technical Support" Value="Technical Support" />
                    <asp:ListItem Text="General Inquiry" Value="General Inquiry" />
                    <asp:ListItem Text="Other" Value="Other" />
                </asp:DropDownList>

                <asp:RequiredFieldValidator ID="rfvSubject" runat="server"
                    ControlToValidate="ddlSubject"
                    InitialValue=""
                    ErrorMessage="Please select a subject."
                    CssClass="field-error"
                    Display="Dynamic" />
            </div>

            <div class="form-group">
                <label>Message *</label>

                <asp:TextBox ID="txtMessage" runat="server"
                    TextMode="MultiLine"
                    Rows="5"
                    MaxLength="2000"
                    CssClass="contact-input contact-textarea"
                    placeholder="Describe your query in detail..." />

                <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                    ControlToValidate="txtMessage"
                    ErrorMessage="Message is required."
                    CssClass="field-error"
                    Display="Dynamic" />
            </div>

            <asp:Button ID="btnSend" runat="server"
                Text="Send Message →"
                CssClass="contact-submit"
                OnClick="btnSend_Click" />

        </div>

        <!-- RIGHT COLUMN -->

        <div class="contact-sidebar">

            <div class="contact-info-card">
                <h3>Contact Information</h3>

                <div class="info-item">
                    <span>Email</span>
                    <p>technoplanet@rku.ac.in</p>
                </div>

                <div class="info-item">
                    <span>Phone</span>
                    <p>+91 98765 43210</p>
                </div>

                <div class="info-item">
                    <span>WhatsApp</span>
                    <p>+91 98765 43211</p>
                </div>

                <div class="info-item">
                    <span>Address</span>
                    <p>
                        RK University main campus, Kasturbadham,<br />
                        Rajkot - 360020
                    </p>
                </div>
            </div>

            <div class="contact-info-card">
                <h3>Coordinators</h3>

                <div class="coordinator">
                    <div class="coordinator-avatar">MS</div>
                    <div>
                        <strong>Mandeep Singh</strong>
                        <span>Student Coordinator</span>
                        <small>+91 98765 00001</small>
                    </div>
                </div>

                <div class="coordinator">
                    <div class="coordinator-avatar">GD</div>
                    <div>
                        <strong>Gaurav Gupta</strong>
                        <span>Technical Lead</span>
                        <small>+91 98765 00002</small>
                    </div>
                </div>
            </div>

            <div class="contact-info-card social-card">
                <h3>Follow Us</h3>

                <div class="social-links">
                    <a href="#" target="_blank">Instagram</a>
                    <a href="#" target="_blank">Twitter</a>
                    <a href="#" target="_blank">LinkedIn</a>
                    <a href="#" target="_blank">YouTube</a>
                </div>
            </div>

        </div>

    </div>

</asp:Content>