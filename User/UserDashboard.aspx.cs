using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace TechnoPlanet.User
{
    public partial class UserDashboard : Page
    {
        private readonly string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check whether user is logged in
            if (Session["UserID"] == null ||
                Session["UserRole"] == null)
            {
                RedirectToLogin();
                return;
            }

            // Allow only Student and Coordinator accounts
            string role = Session["UserRole"].ToString();

            if (role != "Student" && role != "Coordinator")
            {
                RedirectToLogin();
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            int userID;

            if (!int.TryParse(Session["UserID"].ToString(), out userID))
            {
                RedirectToLogin();
                return;
            }

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    con.Open();

                    // 1. Get participant details
                    string userQuery = @"
                        SELECT FullName, EnrollmentNo
                        FROM dbo.Users
                        WHERE UserID = @UserID
                          AND IsActive = 1";

                    string enrollmentNo = "";

                    using (SqlCommand cmd =
                        new SqlCommand(userQuery, con))
                    {
                        cmd.Parameters.Add("@UserID", SqlDbType.Int)
                            .Value = userID;

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string name =
                                    reader["FullName"].ToString();

                                enrollmentNo =
                                    reader["EnrollmentNo"].ToString();

                                lblWelcomeName.Text =
                                    Server.HtmlEncode(name);
                            }
                            else
                            {
                                Session.Clear();
                                Session.Abandon();

                                RedirectToLogin();
                                return;
                            }
                        }
                    }

                    // 2. Count participant registrations
                    string registrationQuery = @"
                        SELECT COUNT(DISTINCT tm.RegistrationID)
                        FROM dbo.TeamMembers tm
                        INNER JOIN dbo.Registrations r
                            ON tm.RegistrationID = r.RegistrationID
                        WHERE tm.EnrollmentNo = @EnrollmentNo";

                    using (SqlCommand cmd =
                        new SqlCommand(registrationQuery, con))
                    {
                        cmd.Parameters.Add("@EnrollmentNo",
                            SqlDbType.NVarChar, 30).Value = enrollmentNo;

                        int totalRegistrations =
                            Convert.ToInt32(cmd.ExecuteScalar());

                        lblTotalRegistrations.Text =
                            totalRegistrations.ToString();
                    }

                    // 3. Count upcoming events
                    string upcomingQuery = @"
                        SELECT COUNT(*)
                        FROM dbo.Events
                        WHERE EventDate >= CAST(GETDATE() AS DATE)";

                    using (SqlCommand cmd =
                        new SqlCommand(upcomingQuery, con))
                    {
                        int upcomingEvents =
                            Convert.ToInt32(cmd.ExecuteScalar());

                        lblUpcomingEvents.Text =
                            upcomingEvents.ToString();

                        // Show empty state only when no upcoming events exist
                        pnlNoUpcomingEvents.Visible =
                            upcomingEvents == 0;
                    }

                    // 4. Count teams joined
                    string teamsQuery = @"
                        SELECT COUNT(DISTINCT r.RegistrationID)
                        FROM dbo.Registrations r
                        INNER JOIN dbo.TeamMembers tm
                            ON r.RegistrationID = tm.RegistrationID
                        WHERE tm.EnrollmentNo = @EnrollmentNo
                          AND r.TeamName IS NOT NULL
                          AND LTRIM(RTRIM(r.TeamName)) <> ''";

                    using (SqlCommand cmd =
                        new SqlCommand(teamsQuery, con))
                    {
                        cmd.Parameters.Add("@EnrollmentNo",
                            SqlDbType.NVarChar, 30).Value = enrollmentNo;

                        int teamsJoined =
                            Convert.ToInt32(cmd.ExecuteScalar());

                        lblTeamsJoined.Text =
                            teamsJoined.ToString();
                    }
                }
            }
            catch (Exception)
            {
                lblTotalRegistrations.Text = "—";
                lblUpcomingEvents.Text = "—";
                lblTeamsJoined.Text = "—";

                pnlNoUpcomingEvents.Visible = false;
            }
        }

        private void RedirectToLogin()
        {
            Response.Redirect("~/Login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}