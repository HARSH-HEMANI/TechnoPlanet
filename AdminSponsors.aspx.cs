
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class AdminSponsors : System.Web.UI.Page
    {
        string cs = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSponsors();
            }
        }

        // Load all sponsors
        private void LoadSponsors()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT SponsorID, SponsorName,
                                 SponsorType, IsActive
                                 FROM Sponsors
                                 ORDER BY CreatedAt DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();

                da.Fill(dt);

                gvSponsors.DataSource = dt;
                gvSponsors.DataBind();
            }
        }

        // Open Add Sponsor modal
        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            ClearForm();

            lblFormTitle.Text = "Add Sponsor";
            pnlForm.Visible = true;
        }

        // Save new or edited sponsor
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                if (string.IsNullOrEmpty(hfSponsorID.Value))
                {
                    string query = @"INSERT INTO Sponsors
                        (SponsorName, SponsorType, LogoPath,
                         WebsiteURL, Description, IsActive)
                        VALUES
                        (@Name, @Type, @Logo, @Website,
                         @Description, @Active)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        AddSponsorParameters(cmd);

                        cmd.ExecuteNonQuery();
                    }

                    lblMessage.Text = "Sponsor added successfully!";
                }
                else
                {
                    string query = @"UPDATE Sponsors
                        SET SponsorName = @Name,
                            SponsorType = @Type,
                            LogoPath = @Logo,
                            WebsiteURL = @Website,
                            Description = @Description,
                            IsActive = @Active
                        WHERE SponsorID = @ID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        AddSponsorParameters(cmd);

                        cmd.Parameters.AddWithValue(
                            "@ID",
                            Convert.ToInt32(hfSponsorID.Value));

                        cmd.ExecuteNonQuery();
                    }

                    lblMessage.Text = "Sponsor updated successfully!";
                }
            }

            pnlForm.Visible = false;
            ClearForm();
            LoadSponsors();
        }

        // Add parameters to SQL command
        private void AddSponsorParameters(SqlCommand cmd)
        {
            cmd.Parameters.AddWithValue("@Name", txtSponsorName.Text.Trim());
            cmd.Parameters.AddWithValue("@Type", ddlSponsorType.SelectedValue);

            cmd.Parameters.AddWithValue("@Logo",
                string.IsNullOrWhiteSpace(txtLogoPath.Text)
                ? (object)DBNull.Value : txtLogoPath.Text.Trim());

            cmd.Parameters.AddWithValue("@Website",
                string.IsNullOrWhiteSpace(txtWebsiteURL.Text)
                ? (object)DBNull.Value : txtWebsiteURL.Text.Trim());

            cmd.Parameters.AddWithValue("@Description",
                string.IsNullOrWhiteSpace(txtDescription.Text)
                ? (object)DBNull.Value : txtDescription.Text.Trim());

            cmd.Parameters.AddWithValue("@Active", chkIsActive.Checked);
        }

        // Handle Edit, Activate/Deactivate and Delete
        protected void gvSponsors_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditSponsor")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"SELECT * FROM Sponsors
                                     WHERE SponsorID = @ID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);

                    con.Open();

                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        hfSponsorID.Value = id.ToString();

                        txtSponsorName.Text = dr["SponsorName"].ToString();
                        ddlSponsorType.SelectedValue = dr["SponsorType"].ToString();
                        txtLogoPath.Text = dr["LogoPath"].ToString();
                        txtWebsiteURL.Text = dr["WebsiteURL"].ToString();
                        txtDescription.Text = dr["Description"].ToString();

                        chkIsActive.Checked = Convert.ToBoolean(dr["IsActive"]);

                        lblFormTitle.Text = "Edit Sponsor";
                        pnlForm.Visible = true;
                    }

                    dr.Close();
                }
            }

            else if (e.CommandName == "ToggleStatus")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"UPDATE Sponsors
                        SET IsActive = CASE
                            WHEN IsActive = 1 THEN 0
                            ELSE 1
                        END
                        WHERE SponsorID = @ID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = "Sponsor status updated!";
                LoadSponsors();
            }

            else if (e.CommandName == "DeleteSponsor")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"DELETE FROM Sponsors
                                     WHERE SponsorID = @ID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", id);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMessage.Text = "Sponsor deleted successfully!";
                LoadSponsors();
            }
        }

        // Cancel form
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            pnlForm.Visible = false;
        }

        // Reset fields
        private void ClearForm()
        {
            hfSponsorID.Value = "";
            txtSponsorName.Text = "";
            ddlSponsorType.SelectedIndex = 0;
            txtLogoPath.Text = "";
            txtWebsiteURL.Text = "";
            txtDescription.Text = "";
            chkIsActive.Checked = true;
        }
    }
}