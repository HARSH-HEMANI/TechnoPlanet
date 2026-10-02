using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class Events : System.Web.UI.Page
    {
        protected void FilterEvents_Click(object sender, EventArgs e)
        {
            LinkButton clickedButton = (LinkButton)sender;

            string category = clickedButton.CommandArgument;

            // Update active button
            btnAll.CssClass = "filter-btn";
            btnTechnical.CssClass = "filter-btn";
            btnNonTechnical.CssClass = "filter-btn";

            clickedButton.CssClass = "filter-btn active";

            // Show or hide events
            pnlCodeStorm.Visible =
                category == "All" || category == "Technical";

            pnlInnovateTon.Visible =
                category == "All" || category == "Technical";

            pnlRoboWars.Visible =
                category == "All" || category == "Technical";

            //pnlTechnoQuiz.Visible =
            //    category == "All" || category == "Non-Technical";
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }
    }
}