
using System;
using System.Web.UI;

namespace TechnoPlanet
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string subject = ddlSubject.SelectedValue;
            string message = txtMessage.Text.Trim();

            if (name.Length > 100 ||
                email.Length > 100 ||
                message.Length > 2000)
            {
                lblMessage.Text = "Please check the length of your inputs.";
                lblMessage.Visible = true;
                return;
            }

            // Form validation successful.
            // Email/database integration will be added separately.

            lblMessage.Text =
                "Thank you, " + Server.HtmlEncode(name) +
                "! Your message has been validated successfully.";

            lblMessage.Visible = true;

            txtName.Text = "";
            txtEmail.Text = "";
            ddlSubject.SelectedIndex = 0;
            txtMessage.Text = "";
        }
    }
}