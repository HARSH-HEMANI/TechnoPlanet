using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class AdminParticipants : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEvents();
                LoadParticipants();
            }
        }

        // Load events into dropdown
        private void LoadEvents()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT EventID, EventName FROM Events ORDER BY EventName";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();

                    ddlEvents.DataSource = cmd.ExecuteReader();
                    ddlEvents.DataTextField = "EventName";
                    ddlEvents.DataValueField = "EventID";
                    ddlEvents.DataBind();
                }
            }

            ddlEvents.Items.Insert(0, new ListItem("All Events", "0"));
        }

        // Load participants with optional event and search filters
        private void LoadParticipants()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT
                        TM.MemberID,
                        TM.StudentName,
                        TM.EnrollmentNo,
                        TM.Email,
                        TM.Phone,
                        TM.CollegeName,
                        E.EventName,
                        ISNULL(NULLIF(R.TeamName, ''), 'Individual') AS TeamName,
                        CASE
                            WHEN TM.IsLeader = 1 THEN 'Team Leader'
                            ELSE 'Member'
                        END AS ParticipantRole
                    FROM TeamMembers TM
                    INNER JOIN Registrations R
                        ON TM.RegistrationID = R.RegistrationID
                    INNER JOIN Events E
                        ON R.EventID = E.EventID
                    WHERE
                        (@EventID = 0 OR R.EventID = @EventID)
                        AND
                        (
                            @Search = ''
                            OR TM.StudentName LIKE '%' + @Search + '%'
                            OR TM.EnrollmentNo LIKE '%' + @Search + '%'
                        )
                    ORDER BY TM.MemberID DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@EventID", SqlDbType.Int).Value =
                        Convert.ToInt32(ddlEvents.SelectedValue);

                    cmd.Parameters.Add("@Search", SqlDbType.NVarChar, 100).Value =
                        txtSearch.Text.Trim();

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvParticipants.DataSource = dt;
                        gvParticipants.DataBind();
                    }
                }
            }
        }

        // Search button
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadParticipants();
        }

        // Reset filters
        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlEvents.SelectedValue = "0";
            txtSearch.Text = "";

            lblMessage.Text = "";
            LoadParticipants();
        }

        // Event dropdown change
        protected void ddlEvents_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadParticipants();
        }

        // View participant details
        protected void gvParticipants_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewParticipant")
            {
                int memberID = Convert.ToInt32(e.CommandArgument);

                LoadParticipantDetails(memberID);

                pnlDetails.Visible = true;
            }
        }

        // Fetch selected participant details
        private void LoadParticipantDetails(int memberID)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT
                        TM.StudentName,
                        TM.EnrollmentNo,
                        TM.Email,
                        TM.Phone,
                        TM.CollegeName,
                        E.EventName,
                        ISNULL(NULLIF(R.TeamName, ''), 'Individual') AS TeamName,
                        CASE
                            WHEN TM.IsLeader = 1 THEN 'Team Leader'
                            ELSE 'Member'
                        END AS ParticipantRole
                    FROM TeamMembers TM
                    INNER JOIN Registrations R
                        ON TM.RegistrationID = R.RegistrationID
                    INNER JOIN Events E
                        ON R.EventID = E.EventID
                    WHERE TM.MemberID = @MemberID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@MemberID", SqlDbType.Int).Value = memberID;

                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblName.Text = Server.HtmlEncode(reader["StudentName"].ToString());
                            lblEnrollment.Text = Server.HtmlEncode(reader["EnrollmentNo"].ToString());
                            lblEmail.Text = Server.HtmlEncode(reader["Email"].ToString());
                            lblPhone.Text = Server.HtmlEncode(reader["Phone"].ToString());
                            lblCollege.Text = Server.HtmlEncode(reader["CollegeName"].ToString());
                            lblEvent.Text = Server.HtmlEncode(reader["EventName"].ToString());
                            lblTeam.Text = Server.HtmlEncode(reader["TeamName"].ToString());
                            lblRole.Text = Server.HtmlEncode(reader["ParticipantRole"].ToString());
                        }
                    }
                }
            }
        }

        // Close details modal
        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlDetails.Visible = false;
        }
    }
}