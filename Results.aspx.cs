using System;
using System.Data;
using System.Data.SqlClient;

namespace TechnoPlanet
{
    public partial class Results : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindEvents();
            }
        }

        private void BindEvents()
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

            ddlEvents.Items.Insert(0,
                new System.Web.UI.WebControls.ListItem(
                    "-- Select Event --", ""));
        }

        protected void ddlEvents_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindResults();
        }

        private void BindResults()
        {
            if (string.IsNullOrEmpty(ddlEvents.SelectedValue))
            {
                gvResults.DataSource = null;
                gvResults.DataBind();

                pnlNoResults.Visible = false;
                return;
            }

            int eventId = Convert.ToInt32(ddlEvents.SelectedValue);

            string query = @"
        SELECT
            R.Position,
            COALESCE(
                NULLIF(RG.TeamName, ''),
                TM.StudentName
            ) AS ParticipantName,
            R.AwardTitle,
            R.Remarks
        FROM Results R
        INNER JOIN Registrations RG
            ON R.RegistrationID = RG.RegistrationID
        INNER JOIN TeamMembers TM
            ON RG.RegistrationID = TM.RegistrationID
            AND TM.IsLeader = 1
        WHERE RG.EventID = @EventID
          AND R.IsPublished = 1
        ORDER BY R.Position ASC";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@EventID", SqlDbType.Int).Value = eventId;

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    gvResults.DataSource = dt;
                    gvResults.DataBind();

                    pnlNoResults.Visible = dt.Rows.Count == 0;
                }
            }
        }
    }
}