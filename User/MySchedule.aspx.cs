
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace TechnoPlanet.User
{
    public partial class MySchedule : System.Web.UI.Page
    {
        private readonly string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMySchedule();
            }
        }

        private void LoadMySchedule()
        {
            try
            {
                int userID = Convert.ToInt32(Session["UserID"]);

                string query = @"
                    SELECT DISTINCT
                        r.RegistrationID,
                        e.EventName,
                        e.EventDate,
                        e.Venue,
                        ISNULL(NULLIF(r.TeamName, ''), 'Individual') AS TeamName,
                        r.RegistrationStatus,

                        CASE
                            WHEN e.EventDate < CAST(GETDATE() AS DATE)
                                THEN 'Completed'
                            WHEN e.EventDate = CAST(GETDATE() AS DATE)
                                THEN 'Today'
                            ELSE 'Upcoming'
                        END AS ScheduleLabel

                    FROM Users u

                    INNER JOIN TeamMembers tm
                        ON tm.EnrollmentNo = u.EnrollmentNo

                    INNER JOIN Registrations r
                        ON r.RegistrationID = tm.RegistrationID

                    INNER JOIN Events e
                        ON e.EventID = r.EventID

                    WHERE u.UserID = @UserID

                    ORDER BY e.EventDate ASC, e.EventName ASC;";

                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@UserID", SqlDbType.Int).Value = userID;

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        rptSchedule.DataSource = dt;
                        rptSchedule.DataBind();

                        pnlEmpty.Visible = dt.Rows.Count == 0;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + Server.HtmlEncode(ex.Message);
                lblMessage.Visible = true;
                pnlEmpty.Visible = false;
            }
        }
    }
}