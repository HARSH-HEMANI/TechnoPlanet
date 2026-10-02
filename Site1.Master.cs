using System;
using System.Web;
using System.Web.UI;

namespace TechnoPlanet
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string currentPage = Request.AppRelativeCurrentExecutionFilePath;

            // Reset all navbar links
            lnkHome.CssClass = "nav-item";
            lnkEvents.CssClass = "nav-item";
            lnkResults.CssClass = "nav-item";
            lnkAbout.CssClass = "nav-item";
            lnkContact.CssClass = "nav-item";

            // Highlight the current page
            switch (currentPage.ToLower())
            {
                case "~/default.aspx":
                    lnkHome.CssClass = "nav-item active";
                    break;

                case "~/events.aspx":
                    lnkEvents.CssClass = "nav-item active";
                    break;

                case "~/results.aspx":
                    lnkResults.CssClass = "nav-item active";
                    break;

                case "~/about.aspx":
                    lnkAbout.CssClass = "nav-item active";
                    break;

                case "~/contact.aspx":
                    lnkContact.CssClass = "nav-item active";
                    break;
            }
        }
    }
}