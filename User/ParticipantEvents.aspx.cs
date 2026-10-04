using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace TechnoPlanet.User
{
    public partial class ParticipantEvents : System.Web.UI.Page
    {
        private readonly string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadEvents();
            }
        }

        // Load event categories into dropdown
        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT CategoryID, CategoryName
                    FROM EventCategories
                    ORDER BY CategoryName";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();

                    ddlCategory.DataSource = cmd.ExecuteReader();
                    ddlCategory.DataTextField = "CategoryName";
                    ddlCategory.DataValueField = "CategoryID";
                    ddlCategory.DataBind();
                }
            }

            ddlCategory.Items.Insert(
                0,
                new System.Web.UI.WebControls.ListItem("All Categories", "0")
            );
        }

        // Load all events or filtered events
        private void LoadEvents()
        {
            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT
                        E.EventID,
                        E.EventName,
                        E.Description,
                        E.EventDate,
                        E.Venue,
                        E.PrizePool,
                        E.ImagePath,
                        E.EventStatus,
                        C.CategoryName
                    FROM Events E
                    INNER JOIN EventCategories C
                        ON E.CategoryID = C.CategoryID
                    WHERE (@CategoryID = 0 OR E.CategoryID = @CategoryID)
                    ORDER BY E.EventDate ASC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@CategoryID", SqlDbType.Int)
                        .Value = Convert.ToInt32(ddlCategory.SelectedValue);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }
                }
            }

            rptEvents.DataSource = dt;
            rptEvents.DataBind();

            lblEventCount.Text = dt.Rows.Count + " Events Found";

            pnlNoEvents.Visible = dt.Rows.Count == 0;
        }

        // Category dropdown selection
        protected void ddlCategory_SelectedIndexChanged(
            object sender, EventArgs e)
        {
            LoadEvents();
        }
    }
}