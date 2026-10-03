
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class AdminCategories : System.Web.UI.Page
    {
        string cs = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
            }
        }

        // Load all categories
        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT CategoryID, CategoryName
                                 FROM EventCategories
                                 ORDER BY CategoryID DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvCategories.DataSource = dt;
                gvCategories.DataBind();
            }
        }

        // Open Add Category modal
        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            ClearForm();

            lblFormTitle.Text = "Add Category";
            pnlForm.Visible = true;
        }

        // Add or Update category
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string categoryName = txtCategoryName.Text.Trim();

            if (string.IsNullOrWhiteSpace(categoryName))
                return;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // Check duplicate category name
                string checkQuery = @"
                    SELECT COUNT(*)
                    FROM EventCategories
                    WHERE CategoryName = @Name
                    AND CategoryID <> @ID";

                using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                {
                    checkCmd.Parameters.AddWithValue("@Name", categoryName);

                    checkCmd.Parameters.AddWithValue(
                        "@ID",
                        string.IsNullOrEmpty(hfCategoryID.Value)
                        ? 0
                        : Convert.ToInt32(hfCategoryID.Value));

                    int exists = Convert.ToInt32(checkCmd.ExecuteScalar());

                    if (exists > 0)
                    {
                        lblMessage.Text = "This category already exists.";
                        pnlForm.Visible = true;
                        return;
                    }
                }

                string query;

                if (string.IsNullOrEmpty(hfCategoryID.Value))
                {
                    query = @"INSERT INTO EventCategories (CategoryName)
                              VALUES (@Name)";
                }
                else
                {
                    query = @"UPDATE EventCategories
                              SET CategoryName = @Name
                              WHERE CategoryID = @ID";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Name", categoryName);

                    if (!string.IsNullOrEmpty(hfCategoryID.Value))
                    {
                        cmd.Parameters.AddWithValue(
                            "@ID",
                            Convert.ToInt32(hfCategoryID.Value));
                    }

                    cmd.ExecuteNonQuery();
                }
            }

            lblMessage.Text = string.IsNullOrEmpty(hfCategoryID.Value)
                ? "Category added successfully!"
                : "Category updated successfully!";

            pnlForm.Visible = false;

            ClearForm();
            LoadCategories();
        }

        // Handle Edit and Delete
        protected void gvCategories_RowCommand(
            object sender,
            GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditCategory")
            {
                LoadCategoryForEdit(id);
            }
            else if (e.CommandName == "DeleteCategory")
            {
                DeleteCategory(id);
            }
        }

        // Load category details into modal
        private void LoadCategoryForEdit(int id)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT CategoryID, CategoryName
                                 FROM EventCategories
                                 WHERE CategoryID = @ID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ID", id);

                con.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        hfCategoryID.Value = dr["CategoryID"].ToString();
                        txtCategoryName.Text = dr["CategoryName"].ToString();

                        lblFormTitle.Text = "Edit Category";
                        pnlForm.Visible = true;
                    }
                }
            }
        }

        // Delete category only if no events use it
        private void DeleteCategory(int id)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                string checkQuery = @"
                    SELECT COUNT(*)
                    FROM Events
                    WHERE CategoryID = @ID";

                using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                {
                    checkCmd.Parameters.AddWithValue("@ID", id);

                    int eventCount = Convert.ToInt32(
                        checkCmd.ExecuteScalar());

                    if (eventCount > 0)
                    {
                        lblMessage.Text =
                            "Cannot delete this category because events are assigned to it.";

                        return;
                    }
                }

                string query = @"DELETE FROM EventCategories
                                 WHERE CategoryID = @ID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@ID", id);
                    cmd.ExecuteNonQuery();
                }
            }

            lblMessage.Text = "Category deleted successfully!";
            LoadCategories();
        }

        // Cancel modal
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            pnlForm.Visible = false;
        }

        // Reset form fields
        private void ClearForm()
        {
            hfCategoryID.Value = "";
            txtCategoryName.Text = "";
        }
    }
}