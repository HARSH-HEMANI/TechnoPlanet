using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class AdminTeams : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEvents();
            }
        }

        // Load events into dropdown
        private void LoadEvents()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT EventID, EventName
                    FROM Events
                    ORDER BY EventName;";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();

                    ddlEvents.DataSource = cmd.ExecuteReader();
                    ddlEvents.DataTextField = "EventName";
                    ddlEvents.DataValueField = "EventID";
                    ddlEvents.DataBind();
                }
            }

            ddlEvents.Items.Insert(0,
                new ListItem("-- Select Event --", ""));
        }

        // Event dropdown selection
        protected void ddlEvents_SelectedIndexChanged(
            object sender, EventArgs e)
        {
            pnlMembersModal.Visible = false;

            if (ddlEvents.SelectedIndex > 0)
            {
                LoadTeams();
            }
            else
            {
                gvTeams.DataSource = null;
                gvTeams.DataBind();
            }
        }

        // Load registered teams for selected event
        private void LoadTeams()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT
                        Reg.RegistrationID,
                        Reg.TeamName,
                        Reg.RegistrationDate,
                        COUNT(TM.MemberID) AS MemberCount
                    FROM Registrations Reg
                    LEFT JOIN TeamMembers TM
                        ON Reg.RegistrationID = TM.RegistrationID
                    WHERE Reg.EventID = @EventID
                      AND Reg.TeamName IS NOT NULL
                      AND LTRIM(RTRIM(Reg.TeamName)) <> ''
                    GROUP BY
                        Reg.RegistrationID,
                        Reg.TeamName,
                        Reg.RegistrationDate
                    ORDER BY Reg.RegistrationID DESC;";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@EventID", SqlDbType.Int)
                        .Value = Convert.ToInt32(ddlEvents.SelectedValue);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvTeams.DataSource = dt;
                        gvTeams.DataBind();
                    }
                }
            }
        }

        // View Members button
        protected void gvTeams_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewMembers")
            {
                GridViewRow row =
                    (GridViewRow)((Control)e.CommandSource).NamingContainer;

                int registrationId =
                    Convert.ToInt32(
                        gvTeams.DataKeys[row.RowIndex].Value);

                LoadTeamMembers(registrationId);

                pnlMembersModal.Visible = true;
            }
        }

        // Load member details into modal
        private void LoadTeamMembers(int registrationId)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string teamQuery = @"
                    SELECT RegistrationID, TeamName
                    FROM Registrations
                    WHERE RegistrationID = @RegistrationID;";

                using (SqlCommand cmd = new SqlCommand(teamQuery, con))
                {
                    cmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                        .Value = registrationId;

                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblModalRegistrationID.Text =
                                "Registration ID: " +
                                reader["RegistrationID"].ToString();

                            lblModalTeamName.Text =
                                "Team Name: " +
                                Server.HtmlEncode(
                                    reader["TeamName"].ToString());
                        }
                    }
                }

                string memberQuery = @"
                    SELECT
                        StudentName,
                        EnrollmentNo,
                        Email,
                        Phone,
                        CollegeName,
                        CASE
                            WHEN IsLeader = 1 THEN 'Team Leader'
                            ELSE 'Member'
                        END AS MemberRole
                    FROM TeamMembers
                    WHERE RegistrationID = @RegistrationID
                    ORDER BY IsLeader DESC, MemberID;";

                using (SqlCommand cmd = new SqlCommand(memberQuery, con))
                {
                    cmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                        .Value = registrationId;

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvTeamMembers.DataSource = dt;
                        gvTeamMembers.DataBind();
                    }
                }
            }
        }

        // Close modal
        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlMembersModal.Visible = false;
        }
    }
}