using System;
using System.Web.UI;

namespace TechnoPlanet.User
{
    public partial class Participant : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null ||
                Session["UserRole"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            string role = Session["UserRole"].ToString();

            if (role != "Student" && role != "Coordinator")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string name = Session["FullName"] == null
                    ? "Participant"
                    : Session["FullName"].ToString();

                lblParticipantName.Text = Server.HtmlEncode(name);

                string[] parts = name.Trim().Split(
                    new char[] { ' ' },
                    StringSplitOptions.RemoveEmptyEntries);

                string initials = "";

                if (parts.Length > 0)
                    initials += parts[0][0];

                if (parts.Length > 1)
                    initials += parts[parts.Length - 1][0];

                lblInitials.Text = initials.ToUpper();

                SetActiveNavigation();
            }
        }

        private void SetActiveNavigation()
        {
            string page = System.IO.Path.GetFileName(
                Request.AppRelativeCurrentExecutionFilePath);

            lnkDashboard.CssClass = "nav-link";
            lnkEvents.CssClass = "nav-link";
            lnkRegistrations.CssClass = "nav-link";
            lnkTeams.CssClass = "nav-link";
            lnkSchedule.CssClass = "nav-link";
            lnkResults.CssClass = "nav-link";
            lnkAnnouncements.CssClass = "nav-link";
            lnkProfile.CssClass = "nav-link";

            switch (page)
            {
                case "UserDashboard.aspx":
                    lnkDashboard.CssClass += " active";
                    break;

                case "ParticipantEvents.aspx":
                    lnkEvents.CssClass += " active";
                    break;

                case "ParticipantRegistrations.aspx":
                    lnkRegistrations.CssClass += " active";
                    break;

                case "ParticipantTeams.aspx":
                    lnkTeams.CssClass += " active";
                    break;

                case "ParticipantSchedule.aspx":
                    lnkSchedule.CssClass += " active";
                    break;

                case "ParticipantResults.aspx":
                    lnkResults.CssClass += " active";
                    break;

                case "ParticipantAnnouncements.aspx":
                    lnkAnnouncements.CssClass += " active";
                    break;

                case "ParticipantProfile.aspx":
                    lnkProfile.CssClass += " active";
                    break;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Redirect("~/Login.aspx");
        }
    }
}