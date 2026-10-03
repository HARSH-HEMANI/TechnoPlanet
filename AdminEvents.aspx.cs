
using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class AdminEvents : System.Web.UI.Page
    {
        string cs = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadEvents();
            }
        }

        // Load categories into dropdown
        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT CategoryID, CategoryName FROM EventCategories ORDER BY CategoryName";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();

                da.Fill(dt);

                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();

                ddlCategory.Items.Insert(
                    0,
                    new ListItem("Select Category", "")
                );
            }
        }

        // Load all events
        private void LoadEvents()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
                    SELECT E.EventID,
                           E.EventName,
                           C.CategoryName,
                           E.EventDate,
                           E.ParticipationType,
                           E.EventStatus
                    FROM Events E
                    INNER JOIN EventCategories C
                    ON E.CategoryID = C.CategoryID
                    ORDER BY E.EventID DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();

                da.Fill(dt);

                gvEvents.DataSource = dt;
                gvEvents.DataBind();
            }
        }

        // Open Add Event modal
        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            ClearForm();

            lblFormTitle.Text = "Add Event";
            pnlForm.Visible = true;
        }

        // Save new or edited event
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            int teamSize;

            if (!int.TryParse(txtTeamSize.Text, out teamSize))
            {
                lblMessage.Text = "Please enter a valid team size.";
                pnlForm.Visible = true;
                return;
            }

            if (ddlParticipationType.SelectedValue == "Individual")
            {
                teamSize = 1;
            }
            else if (teamSize < 2)
            {
                lblMessage.Text = "Team events must have at least 2 members.";
                pnlForm.Visible = true;
                return;
            }

            decimal prizePool = 0;
            decimal participationFee = 0;

            if (!string.IsNullOrWhiteSpace(txtPrizePool.Text) &&
                !decimal.TryParse(txtPrizePool.Text, out prizePool))
            {
                lblMessage.Text = "Enter a valid prize pool.";
                pnlForm.Visible = true;
                return;
            }

            if (!string.IsNullOrWhiteSpace(txtParticipationFee.Text) &&
                !decimal.TryParse(txtParticipationFee.Text, out participationFee))
            {
                lblMessage.Text = "Enter a valid participation fee.";
                pnlForm.Visible = true;
                return;
            }

            DateTime eventDate;

            if (!DateTime.TryParseExact(
                txtEventDate.Text,
                "yyyy-MM-dd",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out eventDate))
            {
                lblMessage.Text = "Please select a valid event date.";
                pnlForm.Visible = true;
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                string query;

                if (string.IsNullOrEmpty(hfEventID.Value))
                {
                    query = @"
                        INSERT INTO Events
                        (EventName, Description, EventDate, Venue,
                         PrizePool, ImagePath, EventStatus,
                         ParticipationType, TeamSize,
                         ParticipationFee, CategoryID)
                        VALUES
                        (@Name, @Description, @Date, @Venue,
                         @Prize, @Image, @Status,
                         @Type, @TeamSize, @Fee, @CategoryID)";
                }
                else
                {
                    query = @"
                        UPDATE Events
                        SET EventName = @Name,
                            Description = @Description,
                            EventDate = @Date,
                            Venue = @Venue,
                            PrizePool = @Prize,
                            ImagePath = @Image,
                            EventStatus = @Status,
                            ParticipationType = @Type,
                            TeamSize = @TeamSize,
                            ParticipationFee = @Fee,
                            CategoryID = @CategoryID
                        WHERE EventID = @ID";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Name", txtEventName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@Date", eventDate);
                    cmd.Parameters.AddWithValue("@Venue", txtVenue.Text.Trim());
                    cmd.Parameters.AddWithValue("@Prize", prizePool);

                    cmd.Parameters.AddWithValue("@Image",
                        string.IsNullOrWhiteSpace(txtImagePath.Text)
                        ? (object)DBNull.Value
                        : txtImagePath.Text.Trim());

                    cmd.Parameters.AddWithValue("@Status", ddlEventStatus.SelectedValue);
                    cmd.Parameters.AddWithValue("@Type", ddlParticipationType.SelectedValue);
                    cmd.Parameters.AddWithValue("@TeamSize", teamSize);
                    cmd.Parameters.AddWithValue("@Fee", participationFee);
                    cmd.Parameters.AddWithValue("@CategoryID",
                        Convert.ToInt32(ddlCategory.SelectedValue));

                    if (!string.IsNullOrEmpty(hfEventID.Value))
                    {
                        cmd.Parameters.AddWithValue(
                            "@ID",
                            Convert.ToInt32(hfEventID.Value));
                    }

                    cmd.ExecuteNonQuery();
                }
            }

            lblMessage.Text = string.IsNullOrEmpty(hfEventID.Value)
                ? "Event added successfully!"
                : "Event updated successfully!";

            pnlForm.Visible = false;

            ClearForm();
            LoadEvents();
        }

        // Handle Edit and Delete
        protected void gvEvents_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditEvent")
            {
                LoadEventForEdit(id);
            }
            else if (e.CommandName == "DeleteEvent")
            {
                DeleteEvent(id);
            }
        }

        // Load selected event into modal
        private void LoadEventForEdit(int id)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Events WHERE EventID = @ID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ID", id);

                con.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        hfEventID.Value = id.ToString();

                        txtEventName.Text = dr["EventName"].ToString();
                        txtDescription.Text = dr["Description"].ToString();

                        txtEventDate.Text =
                            Convert.ToDateTime(dr["EventDate"]).ToString("yyyy-MM-dd");

                        txtVenue.Text = dr["Venue"].ToString();
                        txtPrizePool.Text = dr["PrizePool"].ToString();
                        txtImagePath.Text = dr["ImagePath"].ToString();
                        txtParticipationFee.Text = dr["ParticipationFee"].ToString();
                        txtTeamSize.Text = dr["TeamSize"].ToString();

                        ddlCategory.SelectedValue = dr["CategoryID"].ToString();
                        ddlParticipationType.SelectedValue = dr["ParticipationType"].ToString();
                        ddlEventStatus.SelectedValue = dr["EventStatus"].ToString();

                        lblFormTitle.Text = "Edit Event";
                        pnlForm.Visible = true;
                    }
                }
            }
        }

        // Delete event
        private void DeleteEvent(int id)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // Prevent deletion if registrations exist
                string checkQuery = @"
                    SELECT COUNT(*)
                    FROM Registrations
                    WHERE EventID = @ID";

                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@ID", id);

                int registrations = Convert.ToInt32(checkCmd.ExecuteScalar());

                if (registrations > 0)
                {
                    lblMessage.Text =
                        "This event has registrations and cannot be deleted.";
                    return;
                }

                string query = "DELETE FROM Events WHERE EventID = @ID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ID", id);

                cmd.ExecuteNonQuery();
            }

            lblMessage.Text = "Event deleted successfully!";
            LoadEvents();
        }

        // Cancel modal
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            pnlForm.Visible = false;
        }

        // Reset form
        private void ClearForm()
        {
            hfEventID.Value = "";

            txtEventName.Text = "";
            txtDescription.Text = "";
            txtEventDate.Text = "";
            txtVenue.Text = "";
            txtPrizePool.Text = "";
            txtImagePath.Text = "";
            txtParticipationFee.Text = "";
            txtTeamSize.Text = "1";

            ddlCategory.SelectedIndex = 0;
            ddlParticipationType.SelectedValue = "Individual";
            ddlEventStatus.SelectedValue = "Upcoming";
        }
    }
}