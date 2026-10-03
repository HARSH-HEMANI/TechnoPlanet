using System;
using System.Data;
using System.Data.SqlClient;

namespace TechnoPlanet
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStatistics();
                LoadEventSummary();
            }
        }

        private void LoadDashboardStatistics()
        {
            string query = @"
                SELECT
                    (SELECT COUNT(DISTINCT EnrollmentNo)
                     FROM TeamMembers) AS TotalParticipants,

                    (SELECT COUNT(*)
                     FROM Events) AS TotalEvents,

                    (SELECT COUNT(*)
                     FROM Registrations) AS TotalRegistrations,

                    (SELECT COUNT(*)
                     FROM Registrations
                     WHERE TeamName IS NOT NULL
                       AND LTRIM(RTRIM(TeamName)) <> '') AS TotalTeams;
            ";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    con.Open();

                    using (SqlDataReader reader =
                        cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblTotalParticipants.Text =
                                reader["TotalParticipants"].ToString();

                            lblTotalEvents.Text =
                                reader["TotalEvents"].ToString();

                            lblTotalRegistrations.Text =
                                reader["TotalRegistrations"].ToString();

                            lblTotalTeams.Text =
                                reader["TotalTeams"].ToString();
                        }
                    }
                }
            }
        }

        private void LoadEventSummary()
        {
            string query = @"
                SELECT
                    E.EventName,
                    COUNT(R.RegistrationID) AS RegistrationCount
                FROM Events E
                LEFT JOIN Registrations R
                    ON E.EventID = R.EventID
                GROUP BY E.EventID, E.EventName
                ORDER BY E.EventName;
            ";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();

                    adapter.Fill(dt);

                    gvEventSummary.DataSource = dt;
                    gvEventSummary.DataBind();
                }
            }
        }
    }
}