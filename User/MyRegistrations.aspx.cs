using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace TechnoPlanet.User
{
    public partial class MyRegistrations : System.Web.UI.Page
    {
        private readonly string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMyRegistrations();
            }
        }

        private void LoadMyRegistrations()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int userID = Convert.ToInt32(Session["UserID"]);

            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT
                        R.RegistrationID,
                        R.EventID,
                        R.TeamName,
                        R.RegistrationDate,
                        R.RegistrationStatus,
                        E.EventName,
                        E.EventDate,
                        E.Venue
                    FROM Registrations R
                    INNER JOIN Events E
                        ON R.EventID = E.EventID
                    INNER JOIN TeamMembers TM
                        ON R.RegistrationID = TM.RegistrationID
                    INNER JOIN Users U
                        ON TM.EnrollmentNo = U.EnrollmentNo
                    WHERE U.UserID = @UserID
                    ORDER BY R.RegistrationDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@UserID", SqlDbType.Int).Value = userID;

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }
                }
            }

            // Prevent duplicate registration cards if the same
            // user appears more than once in a team.
            DataView uniqueRegistrations = new DataView(dt);
            DataTable registrations = uniqueRegistrations.ToTable(
                true,
                "RegistrationID",
                "EventID",
                "TeamName",
                "RegistrationDate",
                "RegistrationStatus",
                "EventName",
                "EventDate",
                "Venue"
            );

            rptRegistrations.DataSource = registrations;
            rptRegistrations.DataBind();

            lblRegistrationCount.Text = registrations.Rows.Count.ToString();

            pnlNoRegistrations.Visible = registrations.Rows.Count == 0;
        }
    }
}