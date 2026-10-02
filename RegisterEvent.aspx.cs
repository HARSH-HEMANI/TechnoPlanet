using System;
using System.Data;
using System.Data.SqlClient;

namespace TechnoPlanet
{
    public partial class RegisterEvent : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;
              Initial Catalog=TechnoPlanetDB;
              Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSelectedEvent();
            }
        }

        private void LoadSelectedEvent()
        {
            int eventId;

            // Validate EventID from URL
            if (!int.TryParse(Request.QueryString["EventID"], out eventId)
                || eventId <= 0)
            {
                ShowInvalidEvent();
                return;
            }

            string query = @"
                SELECT EventName, ParticipationType
                FROM Events
                WHERE EventID = @EventID;";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@EventID", SqlDbType.Int).Value =
                        eventId;

                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblSelectedEvent.Text =
                                Server.HtmlEncode(
                                    reader["EventName"].ToString());

                            lblParticipationType.Text =
                                Server.HtmlEncode(
                                    reader["ParticipationType"].ToString());
                        }
                        else
                        {
                            ShowInvalidEvent();
                        }
                    }
                }
            }
        }

        private void ShowInvalidEvent()
        {
            lblSelectedEvent.Text = "Invalid Event Selection";
            lblParticipationType.Text = "Unavailable";

            btnSubmitRegistration.Enabled = false;
        }
    }
}