using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class AdminRegistrations : System.Web.UI.Page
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

        // Load all events into dropdown
        private void LoadEvents()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT EventID, EventName FROM Events ORDER BY EventName";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();

                da.Fill(dt);

                ddlEvents.DataSource = dt;
                ddlEvents.DataTextField = "EventName";
                ddlEvents.DataValueField = "EventID";
                ddlEvents.DataBind();

                ddlEvents.Items.Insert(0,
                    new ListItem("-- Select Event --", ""));
            }
        }

        // Load registrations when event is selected
        protected void ddlEvents_SelectedIndexChanged(object sender, EventArgs e)
        {
            gvTeamMembers.DataSource = null;
            gvTeamMembers.DataBind();

            lblSelectedRegistration.Text =
                "Select View Details to see participant information.";

            if (ddlEvents.SelectedIndex > 0)
            {
                LoadRegistrations();
            }
            else
            {
                gvRegistrations.DataSource = null;
                gvRegistrations.DataBind();
            }
        }

        // Fetch registrations for selected event
        private void LoadRegistrations()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT
                        Reg.RegistrationID,
                        COALESCE(
                            NULLIF(Reg.TeamName, ''),
                            (
                                SELECT TOP 1 TM.StudentName
                                FROM TeamMembers TM
                                WHERE TM.RegistrationID = Reg.RegistrationID
                                ORDER BY TM.IsLeader DESC, TM.MemberID
                            )
                        ) AS ParticipantName,
                        Reg.RegistrationDate,
                        Reg.RegistrationStatus
                    FROM Registrations Reg
                    WHERE Reg.EventID = @EventID
                    ORDER BY Reg.RegistrationDate DESC;";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.Add("@EventID", SqlDbType.Int).Value =
                    Convert.ToInt32(ddlEvents.SelectedValue);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                da.Fill(dt);

                gvRegistrations.DataSource = dt;
                gvRegistrations.DataBind();
            }
        }

        // View participant or team members
        protected void gvRegistrations_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "ViewMembers")
                return;

            int registrationId =
                Convert.ToInt32(e.CommandArgument);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT
                        StudentName,
                        EnrollmentNo,
                        Email,
                        Phone,
                        CollegeName,
                        IsLeader
                    FROM TeamMembers
                    WHERE RegistrationID = @RegistrationID
                    ORDER BY IsLeader DESC, MemberID;";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.Add("@RegistrationID", SqlDbType.Int).Value =
                    registrationId;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                da.Fill(dt);

                gvTeamMembers.DataSource = dt;
                gvTeamMembers.DataBind();

                lblSelectedRegistration.Text =
    "Registration ID: " + registrationId;

                pnlRegistrationModal.Visible = true;
            }
        }
        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlRegistrationModal.Visible = false;
        }
    }
}