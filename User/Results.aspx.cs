
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace TechnoPlanet.User
{
    public partial class Results : System.Web.UI.Page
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
                BindEvents();
            }
        }

        private void BindEvents()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT EventID, EventName
                    FROM Events
                    ORDER BY EventName";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();

                    ddlEvents.DataSource = cmd.ExecuteReader();
                    ddlEvents.DataTextField = "EventName";
                    ddlEvents.DataValueField = "EventID";
                    ddlEvents.DataBind();
                }
            }

            ddlEvents.Items.Insert(
                0,
                new ListItem("-- Select Event --", "")
            );

            pnlResults.Visible = false;
            pnlNoResults.Visible = false;
        }

        protected void ddlEvents_SelectedIndexChanged(
            object sender, EventArgs e)
        {
            BindResults();
        }

        private void BindResults()
        {
            pnlResults.Visible = false;
            pnlNoResults.Visible = false;

            if (string.IsNullOrEmpty(ddlEvents.SelectedValue))
            {
                gvResults.DataSource = null;
                gvResults.DataBind();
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

                    if (dt.Rows.Count > 0)
                    {
                        pnlResults.Visible = true;
                    }
                    else
                    {
                        pnlNoResults.Visible = true;
                    }
                }
            }
        }
    }
}