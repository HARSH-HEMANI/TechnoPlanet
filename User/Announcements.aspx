
<%@ Page Title="Announcements" Language="C#" MasterPageFile="~/User/Participant.Master" AutoEventWireup="true" CodeBehind="Announcements.aspx.cs" Inherits="TechnoPlanet.User.Announcements" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Announcements | TechnoPlanet
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="PageStyles" runat="server">

    <link href="participant.css" rel="stylesheet" />

    <style>
        .announcement-header {
            margin-bottom: 28px;
        }

        .announcement-header h2 {
            font-size: 26px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .announcement-header p {
            color: #64748b;
            margin: 0;
        }

        .announcement-list {
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        .announcement-card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 24px;
            box-shadow: 0 4px 15px rgba(15, 23, 42, .04);
            transition: transform .2s ease, box-shadow .2s ease;
        }

        .announcement-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 22px rgba(15, 23, 42, .07);
        }

        .announcement-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 14px;
            flex-wrap: wrap;
        }

        .announcement-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            background: #eef2ff;
            color: #4338ca;
            font-size: 12px;
            font-weight: 700;
        }

        .announcement-date {
            font-size: 13px;
            color: #94a3b8;
        }

        .announcement-card h3 {
            font-size: 19px;
            font-weight: 700;
            color: #1e293b;
            margin: 0 0 12px;
            line-height: 1.5;
        }

        .announcement-description {
            font-size: 14px;
            line-height: 1.8;
            color: #64748b;
            white-space: pre-line;
            overflow-wrap: anywhere;
            margin: 0;
        }

        .announcement-divider {
            border: 0;
            border-top: 1px solid #f1f5f9;
            margin: 18px 0 0;
        }

        .empty-announcements {
            background: #fff;
            border: 1px dashed #cbd5e1;
            border-radius: 14px;
            padding: 50px 20px;
            text-align: center;
            color: #64748b;
        }

        .empty-announcements h3 {
            color: #334155;
            margin-bottom: 8px;
        }

        @media (max-width: 576px) {
            .announcement-header h2 {
                font-size: 22px;
            }

            .announcement-card {
                padding: 18px;
            }

            .announcement-card h3 {
                font-size: 17px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="HeaderTitle" runat="server">
    Announcements
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <div class="announcement-header">
        <h2>Latest Announcements</h2>
        <p>Stay updated with important news and information from TechnoPlanet.</p>
    </div>

    <asp:Label ID="lblMessage" runat="server"
        Visible="false" />

    <asp:Panel ID="pnlEmpty" runat="server"
        Visible="false"
        CssClass="empty-announcements">

        <h3>No Announcements Yet</h3>

        <p>
            There are no published announcements at the moment.
            Please check back later.
        </p>

    </asp:Panel>

    <div class="announcement-list">

        <asp:Repeater ID="rptAnnouncements" runat="server">

            <ItemTemplate>

                <div class="announcement-card">

                    <div class="announcement-top">

                        <span class="announcement-badge">
                            <i class="fa fa-bullhorn"></i>
                            Announcement
                        </span>

                        <span class="announcement-date">
                            <%# Eval("CreatedAt", "{0:dd MMM yyyy}") %>
                        </span>

                    </div>

                    <h3><%#: Eval("Title") %></h3>

                    <p class="announcement-description">
                        <%#: Eval("Description") %>
                    </p>

                    <hr class="announcement-divider" />

                </div>

            </ItemTemplate>

        </asp:Repeater>

    </div>

</asp:Content>