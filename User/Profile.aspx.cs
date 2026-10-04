
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace TechnoPlanet.User
{
    public partial class Profile : System.Web.UI.Page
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
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            int userID = Convert.ToInt32(Session["UserID"]);

            string query = @"
                SELECT FullName, EnrollmentNo, Email,
                       Phone, CollegeName, Branch, CurrentYear
                FROM Users
                WHERE UserID = @UserID";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@UserID", SqlDbType.Int).Value = userID;

                con.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        txtFullName.Text = dr["FullName"].ToString();
                        txtEnrollment.Text = dr["EnrollmentNo"].ToString();
                        txtEmail.Text = dr["Email"].ToString();
                        txtPhone.Text = dr["Phone"].ToString();
                        txtCollege.Text = dr["CollegeName"].ToString();

                        txtBranch.Text = dr["Branch"] == DBNull.Value
                            ? "" : dr["Branch"].ToString();

                        txtCurrentYear.Text = dr["CurrentYear"] == DBNull.Value
                            ? "" : dr["CurrentYear"].ToString();

                        lblDisplayName.Text = dr["FullName"].ToString();

                        string name = dr["FullName"].ToString().Trim();

                        lblInitials.Text = name.Length > 0
                            ? name.Substring(0, 1).ToUpper()
                            : "U";
                    }
                    else
                    {
                        lblMessage.Text = "Profile not found.";
                        lblMessage.CssClass = "profile-message profile-error";
                        lblMessage.Visible = true;
                    }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            int userID = Convert.ToInt32(Session["UserID"]);

            string query = @"
                UPDATE Users
                SET FullName = @FullName,
                    Email = @Email,
                    Phone = @Phone,
                    CollegeName = @CollegeName,
                    Branch = @Branch,
                    CurrentYear = @CurrentYear
                WHERE UserID = @UserID";

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@FullName", SqlDbType.NVarChar, 100)
                        .Value = txtFullName.Text.Trim();

                    cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 100)
                        .Value = txtEmail.Text.Trim();

                    cmd.Parameters.Add("@Phone", SqlDbType.NVarChar, 15)
                        .Value = txtPhone.Text.Trim();

                    cmd.Parameters.Add("@CollegeName", SqlDbType.NVarChar, 150)
                        .Value = txtCollege.Text.Trim();

                    cmd.Parameters.Add("@Branch", SqlDbType.NVarChar, 100)
                        .Value = string.IsNullOrWhiteSpace(txtBranch.Text)
                            ? (object)DBNull.Value : txtBranch.Text.Trim();

                    cmd.Parameters.Add("@CurrentYear", SqlDbType.NVarChar, 20)
                        .Value = string.IsNullOrWhiteSpace(txtCurrentYear.Text)
                            ? (object)DBNull.Value : txtCurrentYear.Text.Trim();

                    cmd.Parameters.Add("@UserID", SqlDbType.Int).Value = userID;

                    con.Open();

                    int rows = cmd.ExecuteNonQuery();

                    if (rows > 0)
                    {
                        lblMessage.Text = "Profile updated successfully!";
                        lblMessage.CssClass = "profile-message profile-success";

                        LoadProfile();
                    }
                    else
                    {
                        lblMessage.Text = "No profile changes were saved.";
                        lblMessage.CssClass = "profile-message profile-error";
                    }

                    lblMessage.Visible = true;
                }
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2601 || ex.Number == 2627)
                {
                    lblMessage.Text = "This email address is already registered.";
                }
                else
                {
                    lblMessage.Text = "Unable to update profile. Please try again.";
                }

                lblMessage.CssClass = "profile-message profile-error";
                lblMessage.Visible = true;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            LoadProfile();

            lblMessage.Visible = false;
        }
    }
}