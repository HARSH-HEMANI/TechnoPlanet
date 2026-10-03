<%@ Page Title="Manage Results"
    Language="C#"
    MasterPageFile="~/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminResults.aspx.cs"
    Inherits="TechnoPlanet.AdminResults" %>

<asp:Content ID="TitleContent"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Manage Results
</asp:Content>

<asp:Content ID="HeaderContent"
    ContentPlaceHolderID="HeaderTitle"
    runat="server">
    Results
</asp:Content>

<asp:Content ID="PageStyles"
    ContentPlaceHolderID="PageStyles"
    runat="server">

    <link href="<%= ResolveUrl("~/content/admin-results.css") %>"
        rel="stylesheet" />

</asp:Content>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <section class="admin-results-page">

        <div class="results-page-heading">
            <div>
                <h1>Manage Results</h1>
                <p>Add, update, and publish event results.</p>
            </div>

            <span class="results-badge">
                <i class="fa-solid fa-trophy"></i>
                Results Management
            </span>
        </div>

        <!-- Event Selection -->

        <div class="results-filter-card">

            <div>
                <h3>Select Event</h3>
                <p>Choose an event to manage its results.</p>
            </div>

            <asp:DropDownList
                ID="ddlEvents"
                runat="server"
                CssClass="admin-results-dropdown"
                AutoPostBack="true"
                OnSelectedIndexChanged="ddlEvents_SelectedIndexChanged">
            </asp:DropDownList>

        </div>

        <!-- Results Table -->

        <div class="results-table-card">

            <div class="results-table-heading">
                <div>
                    <h2>Event Results</h2>
                    <p>Manage participant rankings and awards.</p>
                </div>
            </div>

            <div class="table-responsive">

                <asp:GridView
                    ID="gvAdminResults"
                    runat="server"
                    OnRowCommand="gvAdminResults_RowCommand"
                    AutoGenerateColumns="false"
                    DataKeyNames="RegistrationID"
                    CssClass="admin-table"
                    GridLines="None"
                    EmptyDataText="No registrations found for this event.">

                    <columns>

                        <asp:BoundField
                            DataField="ParticipantName"
                            HeaderText="Participant / Team" />

                        <asp:TemplateField HeaderText="Rank">
                            <itemtemplate>
                                <asp:TextBox
                                    ID="txtPosition"
                                    runat="server"
                                    Text='<%# Eval("Position") %>'
                                    TextMode="Number" />
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Award">
                            <itemtemplate>
                                <asp:TextBox
                                    ID="txtAward"
                                    runat="server"
                                    Text='<%# Eval("AwardTitle") %>' />
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Score">
                            <itemtemplate>
                                <asp:TextBox
                                    ID="txtScore"
                                    runat="server"
                                    Text='<%# Eval("Score") %>'
                                    TextMode="Number" />
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Remarks">
                            <itemtemplate>
                                <asp:TextBox
                                    ID="txtRemarks"
                                    runat="server"
                                    Text='<%# Eval("Remarks") %>' />
                            </itemtemplate>
                        </asp:TemplateField>

                        <%-- Result Status --%>
                        <asp:TemplateField HeaderText="Status">
                            <itemtemplate>
                                <asp:Label
                                    ID="lblStatus"
                                    runat="server"
                                    Text='<%# Convert.ToBoolean(Eval("IsPublished")) ? "Published" : "Draft" %>' />
                            </itemtemplate>
                        </asp:TemplateField>

                        <%-- Actions --%>
                        <asp:TemplateField HeaderText="Action">
                            <itemtemplate>

                                <asp:Button
                                    ID="btnSaveResult"
                                    runat="server"
                                    Text="Save"
                                    CommandName="SaveResult" />

                                <asp:Button
                                    ID="btnTogglePublish"
                                    runat="server"
                                    Text='<%# Convert.ToBoolean(Eval("IsPublished")) ? "Unpublish" : "Publish" %>'
                                    CommandName="TogglePublish" />

                            </itemtemplate>
                        </asp:TemplateField>

                    </columns>

                </asp:GridView>

                <asp:Label
                    ID="lblResultMessage"
                    runat="server"
                    Visible="false"
                    CssClass="result-message"></asp:Label>

            </div>

        </div>

    </section>

</asp:Content>
