
using System;
using System.Data;
using System.Data.SqlClient;

namespace TechnoPlanet.User
{
    public partial class Announcements : System.Web.UI.Page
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
                LoadAnnouncements();
            }
        }

        private void LoadAnnouncements()
        {
            try
            {
                string query = @"
                    SELECT
                        AnnouncementID,
                        Title,
                        Description,
                        CreatedAt
                    FROM Announcements
                    WHERE IsPublished = 1
                    ORDER BY CreatedAt DESC";

                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(query, con))
                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();

                    adapter.Fill(dt);

                    rptAnnouncements.DataSource = dt;
                    rptAnnouncements.DataBind();

                    pnlEmpty.Visible = dt.Rows.Count == 0;
                }
            }
            catch (Exception)
            {
                lblMessage.Text =
                    "Unable to load announcements. Please try again.";

                lblMessage.Visible = true;
                pnlEmpty.Visible = false;
            }
        }
    }
}