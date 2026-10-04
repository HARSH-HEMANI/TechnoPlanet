using System;
using System.Data.SqlClient;

namespace TechnoPlanet
{
    public partial class UserRegister : System.Web.UI.Page
    {
        private readonly string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            Page.Validate("Personal");

            if (!Page.IsValid)
                return;

            mvRegistration.ActiveViewIndex = 1;

            lblStepTitle.Text = "Step 2 of 2 — Account Setup";
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            mvRegistration.ActiveViewIndex = 0;

            lblStepTitle.Text = "Step 1 of 2 — Personal Information";
        }

        protected void btnCreateAccount_Click(object sender, EventArgs e)
        {
            Page.Validate("Account");

            if (!Page.IsValid)
                return;

            string fullName = txtFullName.Text.Trim();
            string enrollmentNo = txtEnrollmentNo.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string college = txtCollege.Text.Trim();
            string branch = ddlBranch.SelectedValue;
            string currentYear = ddlCurrentYear.SelectedValue;
            string password = txtPassword.Text;

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    // Check for existing email or enrollment number
                    string checkQuery = @"
                        SELECT COUNT(*)
                        FROM Users
                        WHERE Email = @Email
                           OR EnrollmentNo = @EnrollmentNo";

                    using (SqlCommand checkCmd =
                        new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", email);
                        checkCmd.Parameters.AddWithValue(
                            "@EnrollmentNo", enrollmentNo);

                        int existingUser =
                            Convert.ToInt32(checkCmd.ExecuteScalar());

                        if (existingUser > 0)
                        {
                            lblMessage.Text =
                                "Email or enrollment number is already registered.";
                            return;
                        }
                    }

                    // Hash password before storing
                    string passwordHash =
                        PasswordHasher.HashPassword(password);

                    // Insert new Student account
                    string insertQuery = @"
                        INSERT INTO Users
                        (
                            FullName,
                            EnrollmentNo,
                            Email,
                            Phone,
                            CollegeName,
                            PasswordHash,
                            UserRole,
                            IsActive,
                            Branch,
                            CurrentYear
                        )
                        VALUES
                        (
                            @FullName,
                            @EnrollmentNo,
                            @Email,
                            @Phone,
                            @CollegeName,
                            @PasswordHash,
                            @UserRole,
                            @IsActive,
                            @Branch,
                            @CurrentYear
                        )";

                    using (SqlCommand cmd =
                        new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@EnrollmentNo", enrollmentNo);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Phone", phone);
                        cmd.Parameters.AddWithValue("@CollegeName", college);
                        cmd.Parameters.AddWithValue("@PasswordHash", passwordHash);

                        cmd.Parameters.AddWithValue("@UserRole", "Student");
                        cmd.Parameters.AddWithValue("@IsActive", true);

                        cmd.Parameters.AddWithValue("@Branch", branch);
                        cmd.Parameters.AddWithValue("@CurrentYear", currentYear);

                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.ForeColor =
                    System.Drawing.Color.Green;

                lblMessage.Text =
                    "Account created successfully! You can now sign in.";

                btnCreateAccount.Enabled = false;
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2601 || ex.Number == 2627)
                {
                    lblMessage.Text =
                        "Email or enrollment number is already registered.";
                }
                else
                {
                    lblMessage.Text =
                        "Unable to create account. Please try again.";
                }
            }
            catch (Exception)
            {
                lblMessage.Text =
                    "Something went wrong. Please try again.";
            }
        }
    }
}