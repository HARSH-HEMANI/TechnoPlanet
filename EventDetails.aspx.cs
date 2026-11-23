using System;
using System.Data.SqlClient;

namespace TechnoPlanet
{
    public partial class EventDetails : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;
              Initial Catalog=TechnoPlanetDB;
              Integrated Security=True;";

        protected void Page_PreInit(object sender, EventArgs e)
        {
            if (Session["UserID"] != null && Session["UserRole"] != null)
            {
                string role = Session["UserRole"].ToString();
                if (role == "Student" || role == "Coordinator")
                {
                    this.MasterPageFile = "~/User/Participant.Master";
                }
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set Back links based on login state
                string backUrl = (Session["UserID"] != null)
                    ? ResolveUrl("~/User/ParticipantEvents.aspx")
                    : ResolveUrl("~/Events.aspx");

                lnkBack.NavigateUrl = backUrl;
                lnkNotFoundBack.NavigateUrl = backUrl;

                LoadEventDetails();
            }
        }

        private void LoadEventDetails()
        {
            int eventId;

            if (!int.TryParse(Request.QueryString["EventID"], out eventId)
                || eventId <= 0)
            {
                ShowNotFound();
                return;
            }

            string query = @"
                SELECT
                    e.EventID,
                    e.EventName,
                    e.Description,
                    e.EventDate,
                    e.Venue,
                    e.PrizePool,
                    e.ImagePath,
                    e.EventStatus,
                    e.ParticipationType,
                    e.TeamSize,
                    e.ParticipationFee,
                    c.CategoryName
                FROM Events e
                INNER JOIN EventCategories c
                    ON e.CategoryID = c.CategoryID
                WHERE e.EventID = @EventID;";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue(
                        "@EventID", eventId);

                    con.Open();

                    using (SqlDataReader reader =
                        cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblEventName.Text =
                                Server.HtmlEncode(
                                    reader["EventName"].ToString());

                            lblCategory.Text =
                                Server.HtmlEncode(
                                    reader["CategoryName"].ToString());

                            lblDescription.Text =
                                Server.HtmlEncode(
                                    reader["Description"].ToString());

                            lblDate.Text =
                                Convert.ToDateTime(
                                    reader["EventDate"])
                                    .ToString("MMMM dd, yyyy");

                            lblVenue.Text =
                                Server.HtmlEncode(
                                    reader["Venue"].ToString());

                            lblPrizePool.Text =
                                Convert.ToDecimal(
                                    reader["PrizePool"])
                                    .ToString("N2");

                            lblStatus.Text =
                                Server.HtmlEncode(
                                    reader["EventStatus"].ToString());

                            lblParticipationType.Text =
                                Server.HtmlEncode(
                                    reader["ParticipationType"].ToString());

                            int teamSize =
                                Convert.ToInt32(reader["TeamSize"]);

                            if (reader["ParticipationType"].ToString() == "Team")
                            {
                                lblTeamSize.Text = teamSize + " Members";
                            }
                            else
                            {
                                lblTeamSize.Text = "Not Applicable";
                            }

                            lblFee.Text =
                                Convert.ToDecimal(
                                    reader["ParticipationFee"])
                                    .ToString("N2");

                            string imagePath =
                                reader["ImagePath"].ToString();

                            if (!string.IsNullOrEmpty(imagePath))
                            {
                                imgEvent.ImageUrl =
                                    ResolveUrl("~/" +
                                    imagePath.TrimStart('~', '/'));
                            }

                            lnkRegister.NavigateUrl = ResolveUrl("~/RegisterEvent.aspx?EventID=" + eventId);
                            pnlEventDetails.Visible = true;
                            pnlNotFound.Visible = false;
                        }
                        else
                        {
                            ShowNotFound();
                        }
                    }
                }
            }
        }

        private void ShowNotFound()
        {
            pnlEventDetails.Visible = false;
            pnlNotFound.Visible = true;
        }
    }
}