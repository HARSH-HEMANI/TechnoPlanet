using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace TechnoPlanet
{
    public partial class Login : System.Web.UI.Page
    {
        private readonly string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ApplyRoleSettings();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            lblMessage.Visible = false;
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;
            string selectedRole = rblLoginRole.SelectedValue;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT UserID, FullName, Email, PasswordHash,
                           UserRole, IsActive
                    FROM dbo.Users
                    WHERE Email = @Email";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 100).Value = email;
                    con.Open();

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (!dr.Read())
                        {
                            ShowLoginError("Invalid email or password.");
                            return;
                        }

                        string storedHash = dr["PasswordHash"].ToString();
                        string actualRole = dr["UserRole"].ToString();
                        bool isActive = Convert.ToBoolean(dr["IsActive"]);

                        if (!PasswordHasher.VerifyPassword(password, storedHash))
                        {
                            ShowLoginError("Invalid email or password.");
                            return;
                        }

                        if (!isActive)
                        {
                            ShowLoginError("Your account is inactive.");
                            return;
                        }

                        if (actualRole != selectedRole)
                        {
                            ShowLoginError("Selected role does not match your account.");
                            return;
                        }

                        // Create session
                        Session["UserID"] = Convert.ToInt32(dr["UserID"]);
                        Session["FullName"] = dr["FullName"].ToString();
                        Session["Email"] = dr["Email"].ToString();
                        Session["UserRole"] = actualRole;
                    }
                }
            }

            // Redirect according to account role
            if (selectedRole == "Admin")
            {
                Response.Redirect("~/AdminDashboard.aspx");
            }
            else if (selectedRole == "Student" || selectedRole == "Coordinator")
            {
                Response.Redirect("~/User/UserDashboard.aspx");
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            Page.Validate("ForgotPassword");
            if (!Page.IsValid)
            {
                KeepModalOpen();
                return;
            }

            string email = txtResetEmail.Text.Trim();
            string newPassword = txtNewPassword.Text;
            string selectedRole = rblLoginRole.SelectedValue; // "Student" or "Admin"

            // Hash the new password using your existing PasswordHasher class
            string newPasswordHash = PasswordHasher.HashPassword(newPassword);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string updateQuery = @"
                    UPDATE dbo.Users
                    SET PasswordHash = @PasswordHash
                    WHERE Email = @Email 
                      AND UserRole = @UserRole 
                      AND IsActive = 1";

                using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                {
                    cmd.Parameters.Add("@PasswordHash", SqlDbType.NVarChar, 255).Value = newPasswordHash;
                    cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 100).Value = email;
                    cmd.Parameters.Add("@UserRole", SqlDbType.NVarChar, 50).Value = selectedRole;

                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        // Clear modal inputs
                        txtResetEmail.Text = string.Empty;
                        txtNewPassword.Text = string.Empty;
                        txtConfirmPassword.Text = string.Empty;
                        lblResetMessage.Visible = false;

                        // Show success message on the main login card
                        lblMessage.Text = "Password updated successfully! Please sign in with your new password.";
                        lblMessage.ForeColor = System.Drawing.Color.FromArgb(22, 163, 74); // Green
                        lblMessage.Visible = true;
                        txtEmail.Text = email;
                    }
                    else
                    {
                        string roleLabel = selectedRole == "Admin" ? "admin" : "participant";
                        lblResetMessage.Text = $"No active {roleLabel} account found with this email.";
                        lblResetMessage.Visible = true;
                        KeepModalOpen();
                    }
                }
            }
        }

        protected void rblLoginRole_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblMessage.Visible = false;
            ApplyRoleSettings();
        }

        private void ApplyRoleSettings()
        {
            bool isParticipant = rblLoginRole.SelectedValue == "Student";
            pnlForgotPassword.Visible = true;
            pnlRegisterPrompt.Visible = isParticipant;
        }

        private void ShowLoginError(string message)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = System.Drawing.Color.FromArgb(220, 38, 38); // Red
            lblMessage.Visible = true;
        }

        private void KeepModalOpen()
        {
            ClientScript.RegisterStartupScript(
                this.GetType(),
                "OpenForgotModal",
                "openForgotModal();",
                true
            );
        }
    }
}