using System;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Web.UI;

namespace TechnoPlanet
{
    public partial class AdminSettings : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSettings();
            }
        }

        // Load existing settings
        private void LoadSettings()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT TOP 1 *
                    FROM PortalSettings
                    ORDER BY SettingID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtAdminName.Text = reader["AdminName"].ToString();
                            txtAdminEmail.Text = reader["AdminEmail"].ToString();

                            txtPortalName.Text = reader["PortalName"].ToString();
                            txtEdition.Text = reader["Edition"].ToString();
                            txtContactEmail.Text = reader["ContactEmail"].ToString();

                            chkRegistrationEnabled.Checked =
                                Convert.ToBoolean(reader["RegistrationEnabled"]);
                        }
                    }
                }
            }
        }

        // Save settings
        protected void btnSaveSettings_Click(object sender, EventArgs e)
        {
            string adminName = txtAdminName.Text.Trim();
            string adminEmail = txtAdminEmail.Text.Trim();
            string portalName = txtPortalName.Text.Trim();
            string edition = txtEdition.Text.Trim();
            string contactEmail = txtContactEmail.Text.Trim();

            // Required field validation
            if (string.IsNullOrWhiteSpace(adminName) ||
                string.IsNullOrWhiteSpace(adminEmail) ||
                string.IsNullOrWhiteSpace(portalName) ||
                string.IsNullOrWhiteSpace(edition) ||
                string.IsNullOrWhiteSpace(contactEmail))
            {
                lblMessage.Text = "All fields are required.";
                return;
            }

            // Email validation
            try
            {
                MailAddress email1 = new MailAddress(adminEmail);
                MailAddress email2 = new MailAddress(contactEmail);
            }
            catch
            {
                lblMessage.Text = "Please enter valid email addresses.";
                return;
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    UPDATE PortalSettings
                    SET
                        AdminName = @AdminName,
                        AdminEmail = @AdminEmail,
                        PortalName = @PortalName,
                        Edition = @Edition,
                        ContactEmail = @ContactEmail,
                        RegistrationEnabled = @RegistrationEnabled,
                        UpdatedAt = GETDATE()
                    WHERE SettingID = (
                        SELECT MIN(SettingID) FROM PortalSettings
                    )";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@AdminName", SqlDbType.NVarChar, 100).Value = adminName;
                    cmd.Parameters.Add("@AdminEmail", SqlDbType.NVarChar, 100).Value = adminEmail;
                    cmd.Parameters.Add("@PortalName", SqlDbType.NVarChar, 100).Value = portalName;
                    cmd.Parameters.Add("@Edition", SqlDbType.NVarChar, 30).Value = edition;
                    cmd.Parameters.Add("@ContactEmail", SqlDbType.NVarChar, 100).Value = contactEmail;
                    cmd.Parameters.Add("@RegistrationEnabled", SqlDbType.Bit).Value =
                        chkRegistrationEnabled.Checked;

                    con.Open();

                    int rows = cmd.ExecuteNonQuery();

                    if (rows > 0)
                    {
                        lblMessage.Text = "Settings saved successfully!";
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        lblMessage.Text = "Settings record not found.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
        }
    }
}