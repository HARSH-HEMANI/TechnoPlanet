using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace TechnoPlanet
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;
            string selectedRole = rblLoginRole.SelectedValue;

            string connectionString =
                @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT UserID, FullName, Email, PasswordHash,
                                UserRole, IsActive
                         FROM Users
                         WHERE Email = @Email";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Email", email);

                    con.Open();

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (!dr.Read())
                        {
                            lblMessage.Text = "Invalid email or password.";
                            return;
                        }

                        string storedHash = dr["PasswordHash"].ToString();
                        string actualRole = dr["UserRole"].ToString();
                        bool isActive = Convert.ToBoolean(dr["IsActive"]);

                        if (!PasswordHasher.VerifyPassword(password, storedHash))
                        {
                            lblMessage.Text = "Invalid email or password.";
                            return;
                        }

                        if (!isActive)
                        {
                            lblMessage.Text = "Your account is inactive.";
                            return;
                        }

                        if (actualRole != selectedRole)
                        {
                            lblMessage.Text = "Selected role does not match your account.";
                            return;
                        }

                        Session["UserID"] = dr["UserID"];
                        Session["FullName"] = dr["FullName"].ToString();
                        Session["Email"] = dr["Email"].ToString();
                        Session["UserRole"] = actualRole;
                    }
                }
            }

            if (selectedRole == "Admin")
            {
                Response.Redirect("AdminDashboard.aspx");
            }
            else
            {
                Response.Redirect("default.aspx");
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ApplyRoleSettings();
            }
        }

        protected void rblLoginRole_SelectedIndexChanged(
            object sender, EventArgs e)
        {
            ApplyRoleSettings();
        }

        private void ApplyRoleSettings()
        {
            bool isParticipant = rblLoginRole.SelectedValue == "Student";

            pnlForgotPassword.Visible = isParticipant;
            pnlRegisterPrompt.Visible = isParticipant;
        }
    }
}