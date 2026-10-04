
<%@ Page Title="Event Results" Language="C#" MasterPageFile="~/User/Participant.Master" AutoEventWireup="true" CodeBehind="Results.aspx.cs" Inherits="TechnoPlanet.User.Results" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Event Results | TechnoPlanet
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageStyles" runat="server">

    <link href="participant.css" rel="stylesheet" />

    <style>
        .results-header {
            margin-bottom: 28px;
        }

        .results-header h2 {
            font-size: 26px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .results-header p {
            color: #64748b;
            margin: 0;
        }

        .results-filter {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 22px;
            margin-bottom: 24px;
        }

        .results-filter label {
            display: block;
            font-weight: 600;
            color: #334155;
            margin-bottom: 10px;
        }

        .event-dropdown {
            width: 100%;
            max-width: 420px;
            padding: 12px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 9px;
            font-size: 14px;
            color: #334155;
            background: #fff;
            outline: none;
        }

        .event-dropdown:focus {
            border-color: #6366f1;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, .12);
        }

        .results-container {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(15, 23, 42, .04);
        }

        .results-table {
            width: 100%;
            border-collapse: collapse;
        }

        .results-table th {
            background: #f8fafc;
            color: #475569;
            font-size: 13px;
            font-weight: 700;
            text-align: left;
            padding: 16px;
            border-bottom: 1px solid #e2e8f0;
            white-space: nowrap;
        }

        .results-table td {
            padding: 16px;
            color: #475569;
            font-size: 14px;
            border-bottom: 1px solid #f1f5f9;
        }

        .results-table tr:last-child td {
            border-bottom: none;
        }

        .position-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            background: #eef2ff;
            color: #4338ca;
            font-weight: 700;
            font-size: 13px;
        }

        .no-results {
            background: #fff;
            border: 1px dashed #cbd5e1;
            border-radius: 14px;
            padding: 45px 20px;
            text-align: center;
            color: #64748b;
        }

        .no-results h3 {
            color: #334155;
            margin-bottom: 8px;
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        @media (max-width: 576px) {
            .results-header h2 {
                font-size: 22px;
            }

            .results-table th,
            .results-table td {
                padding: 12px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="HeaderTitle" runat="server">
    Event Results
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="results-header">
        <h2>Event Results</h2>
        <p>Discover the winners and achievements of TechnoPlanet events.</p>
    </div>

    <div class="results-filter">

        <label for="<%= ddlEvents.ClientID %>">
            Select Event
        </label>

        <asp:DropDownList
            ID="ddlEvents"
            runat="server"
            CssClass="event-dropdown"
            AutoPostBack="true"
            OnSelectedIndexChanged="ddlEvents_SelectedIndexChanged">
        </asp:DropDownList>

    </div>

    <asp:Panel ID="pnlNoResults" runat="server"
        Visible="false" CssClass="no-results">

        <h3>No Published Results</h3>

        <p>
            Results for this event have not been published yet.
            Please check back later.
        </p>

    </asp:Panel>

    <asp:Panel ID="pnlResults" runat="server" Visible="false"
        CssClass="results-container">

        <div class="table-responsive">

            <asp:GridView
                ID="gvResults"
                runat="server"
                AutoGenerateColumns="false"
                CssClass="results-table"
                GridLines="None"
                Width="100%">

                <Columns>

                    <asp:TemplateField HeaderText="Position">
                        <ItemTemplate>
                            <span class="position-badge">
                                <%# Eval("Position") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField
                        DataField="ParticipantName"
                        HeaderText="Participant / Team" />

                    <asp:BoundField
                        DataField="AwardTitle"
                        HeaderText="Award" />

                    <asp:BoundField
                        DataField="Remarks"
                        HeaderText="Remarks" />

                </Columns>

                <EmptyDataTemplate>
                    No published results available.
                </EmptyDataTemplate>

            </asp:GridView>

        </div>

    </asp:Panel>

</asp:Content>