<%@ Page Title="My Schedule" Language="C#" MasterPageFile="~/User/Participant.Master" AutoEventWireup="true" CodeBehind="MySchedule.aspx.cs" Inherits="TechnoPlanet.User.MySchedule" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Schedule | TechnoPlanet
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageStyles" runat="server">
    <link href="participant.css" rel="stylesheet" />
    <style>
        .schedule-header {
            margin-bottom: 28px;
        }

        .schedule-header h2 {
            font-size: 26px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .schedule-header p {
            color: #64748b;
            margin: 0;
        }

        .schedule-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }

        .schedule-card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 22px;
            box-shadow: 0 4px 15px rgba(15, 23, 42, .04);
        }

        .schedule-card h3 {
            font-size: 19px;
            font-weight: 700;
            color: #1e293b;
            margin: 12px 0;
        }

        .schedule-date {
            color: #4f46e5;
            font-weight: 600;
            font-size: 14px;
        }

        .schedule-detail {
            color: #64748b;
            font-size: 14px;
            margin: 10px 0;
        }

        .schedule-status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            background: #dcfce7;
            color: #166534;
        }

        .schedule-status.completed {
            background: #e2e8f0;
            color: #475569;
        }

        .empty-schedule {
            background: #fff;
            border: 1px dashed #cbd5e1;
            border-radius: 14px;
            padding: 45px 20px;
            text-align: center;
            color: #64748b;
        }

        @media (max-width: 576px) {
            .schedule-header h2 {
                font-size: 22px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="HeaderTitle" runat="server">
    My Schedule
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="schedule-header">
        <h2>My Event Schedule</h2>
        <p>Keep track of your registered events and their schedules.</p>
    </div>

    <asp:Label ID="lblMessage" runat="server"
        Visible="false" />

    <asp:Panel ID="pnlEmpty" runat="server" Visible="false"
        CssClass="empty-schedule">
        <h3>No Events Found</h3>
        <p>You haven't registered for any events yet.</p>
    </asp:Panel>

    <div class="schedule-grid">

        <asp:Repeater ID="rptSchedule" runat="server">

            <ItemTemplate>

                <div class="schedule-card">

                    <span class="schedule-status">
                        <%# Eval("ScheduleLabel") %>
                    </span>

                    <h3><%# Eval("EventName") %></h3>

                    <div class="schedule-date">
                        <%# Eval("EventDate", "{0:dddd, dd MMM yyyy}") %>
                    </div>

                    <div class="schedule-detail">
                        <strong>Venue:</strong>
                        <%# Eval("Venue") %>
                    </div>

                    <div class="schedule-detail">
                        <strong>Team:</strong>
                        <%# Eval("TeamName") %>
                    </div>

                    <div class="schedule-detail">
                        <strong>Registration:</strong>
                        <%# Eval("RegistrationStatus") %>
                    </div>

                </div>

            </ItemTemplate>

        </asp:Repeater>

    </div>

</asp:Content>