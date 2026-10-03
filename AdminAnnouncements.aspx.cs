
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class AdminAnnouncements : System.Web.UI.Page
    {
        string cs = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAnnouncements();
            }
        }

        // Load all announcements
        private void LoadAnnouncements()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT AnnouncementID, Title,
                                 CreatedAt, IsPublished
                                 FROM Announcements
                                 ORDER BY CreatedAt DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();

                da.Fill(dt);

                gvAnnouncements.DataSource = dt;
                gvAnnouncements.DataBind();
            }
        }

        // Show Add Announcement form
        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            ClearForm();

            lblFormTitle.Text = "Add Announcement";
            pnlForm.Visible = true;
        }

        // Save new or edited announcement
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                if (string.IsNullOrEmpty(hfAnnouncementID.Value))
                {
                    string query = @"INSERT INTO Announcements
                                     (Title, Description)
                                     VALUES (@Title, @Description)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());

                        cmd.ExecuteNonQuery();
                    }

                    lblMessage.Text = "Announcement added successfully!";
                }
                else
                {
                    string query = @"UPDATE Announcements
                                     SET Title = @Title,
                                         Description = @Description,
                                         UpdatedAt = GETDATE()
                                     WHERE AnnouncementID = @ID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@ID", Convert.ToInt32(hfAnnouncementID.Value));

                        cmd.ExecuteNonQuery();
                    }

                    lblMessage.Text = "Announcement updated successfully!";
                }
            }

            pnlForm.Visible = false;
            ClearForm();
            LoadAnnouncements();
        }

        // Edit / Delete / Publish commands
        protected void gvAnnouncements_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditAnnouncement")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"SELECT Title, Description
                                     FROM Announcements
                                     WHERE AnnouncementID = @ID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);

                    con.Open();

                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        hfAnnouncementID.Value = id.ToString();
                        txtTitle.Text = dr["Title"].ToString();
                        txtDescription.Text = dr["Description"].ToString();

                        lblFormTitle.Text = "Edit Announcement";
                        pnlForm.Visible = true;
                    }

                    dr.Close();
                }
            }

            else if (e.CommandName == "TogglePublish")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"UPDATE Announcements
                                     SET IsPublished = CASE
                                         WHEN IsPublished = 1 THEN 0
                                         ELSE 1
                                     END
                                     WHERE AnnouncementID = @ID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = "Announcement status updated!";
                LoadAnnouncements();
            }

            else if (e.CommandName == "DeleteAnnouncement")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"DELETE FROM Announcements
                                     WHERE AnnouncementID = @ID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = "Announcement deleted successfully!";
                LoadAnnouncements();
            }
        }

        // Cancel form
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            pnlForm.Visible = false;
        }

        // Reset input fields
        private void ClearForm()
        {
            hfAnnouncementID.Value = "";
            txtTitle.Text = "";
            txtDescription.Text = "";
        }
    }
}