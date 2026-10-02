using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class Events : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;
              Initial Catalog=TechnoPlanetDB;
              Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEvents("All");
            }
        }

        private void LoadEvents(string category)
        {
            string query = @"
                SELECT
                    e.EventID,
                    e.EventName,
                    e.Description,
                    e.EventDate,
                    e.Venue,
                    e.PrizePool,
                    e.ImagePath,
                    e.EventStatus,
                    c.CategoryName
                FROM Events e
                INNER JOIN EventCategories c
                    ON e.CategoryID = c.CategoryID
                WHERE @Category = 'All'
                   OR c.CategoryName = @Category
                ORDER BY e.EventID;";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.Add(
                        "@Category",
                        SqlDbType.NVarChar,
                        50
                    ).Value = category;

                    using (SqlDataAdapter adapter =
                        new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();

                        adapter.Fill(dt);

                        // Bind database records to Repeater
                        rptEvents.DataSource = dt;
                        rptEvents.DataBind();

                        // Show message if no events are available
                        pnlNoEvents.Visible = (dt.Rows.Count == 0);
                    }
                }
            }
        }

        protected void FilterEvents_Click(
            object sender,
            EventArgs e)
        {
            LinkButton clickedButton =
                (LinkButton)sender;

            string category =
                clickedButton.CommandArgument;

            btnAll.CssClass = "filter-btn";
            btnTechnical.CssClass = "filter-btn";
            btnNonTechnical.CssClass = "filter-btn";

            clickedButton.CssClass = "filter-btn active";

            LoadEvents(category);
        }
    }
}