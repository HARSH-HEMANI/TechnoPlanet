using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class AdminResults : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEvents();
            }
        }

        private void LoadEvents()
        {
            string query = @"
                SELECT EventID, EventName
                FROM Events
                ORDER BY EventName;
            ";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    ddlEvents.DataSource = dt;
                    ddlEvents.DataTextField = "EventName";
                    ddlEvents.DataValueField = "EventID";
                    ddlEvents.DataBind();

                    ddlEvents.Items.Insert(
                        0,
                        new ListItem("-- Select Event --", "")
                    );
                }
            }
        }

        protected void ddlEvents_SelectedIndexChanged(
            object sender, EventArgs e)
        {
            // Clear previous success or error message
            lblResultMessage.Text = "";
            lblResultMessage.Visible = false;

            if (ddlEvents.SelectedIndex > 0)
            {
                LoadResults();
            }
            else
            {
                gvAdminResults.DataSource = null;
                gvAdminResults.DataBind();
            }
        }


        //Registrations is now the main table.
        // LEFT JOIN includes registrations even when no result exists.
        // Existing result information is loaded where available.
        // RegistrationID is included for the GridView's DataKeyNames.
        // Team registrations display their team name; individual registrations display the leader's name.
        private void LoadResults()
        {
            string query = @"
        SELECT
            Reg.RegistrationID,

            COALESCE(
                NULLIF(Reg.TeamName, ''),
                (
                    SELECT TOP 1 TM.StudentName
                    FROM TeamMembers TM
                    WHERE TM.RegistrationID = Reg.RegistrationID
                    ORDER BY TM.IsLeader DESC, TM.MemberID
                )
            ) AS ParticipantName,

            Res.Position,
            Res.AwardTitle,
            Res.Score,
            Res.Remarks,
            ISNULL(Res.IsPublished, 0) AS IsPublished

        FROM Registrations Reg

        LEFT JOIN Results Res
            ON Reg.RegistrationID = Res.RegistrationID

        WHERE Reg.EventID = @EventID

        ORDER BY
            CASE WHEN Res.Position IS NULL THEN 1 ELSE 0 END,
            Res.Position,
            ParticipantName;
    ";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(query, con))
                {
                    adapter.SelectCommand.Parameters.Add(
                        "@EventID",
                        SqlDbType.Int
                    ).Value = Convert.ToInt32(ddlEvents.SelectedValue);

                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    gvAdminResults.DataSource = dt;
                    gvAdminResults.DataBind();
                }
            }
        }

        protected void gvAdminResults_RowCommand(
    object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "TogglePublish")
            {
                TogglePublishResult(e);
                return;
            }

            if (e.CommandName != "SaveResult")
                return;

            GridViewRow row =
                (GridViewRow)((Control)e.CommandSource).NamingContainer;

            int registrationId =
                Convert.ToInt32(gvAdminResults.DataKeys[row.RowIndex].Value);

            TextBox txtPosition =
                (TextBox)row.FindControl("txtPosition");

            TextBox txtAward =
                (TextBox)row.FindControl("txtAward");

            TextBox txtScore =
                (TextBox)row.FindControl("txtScore");

            TextBox txtRemarks =
                (TextBox)row.FindControl("txtRemarks");

            // Validate Rank
            int position;

            if (!int.TryParse(txtPosition.Text.Trim(), out position) ||
                position <= 0)
            {
                ShowResultMessage(
                    "Please enter a valid Rank greater than zero.",
                    false);
                return;
            }

            // Validate optional Score
            decimal score;
            object scoreValue = DBNull.Value;

            if (!string.IsNullOrWhiteSpace(txtScore.Text))
            {
                if (!decimal.TryParse(
                    txtScore.Text.Trim(),
                    NumberStyles.Number,
                    CultureInfo.InvariantCulture,
                    out score) || score < 0)
                {
                    ShowResultMessage(
                        "Please enter a valid non-negative Score.",
                        false);
                    return;
                }

                scoreValue = score;
            }

            string award = txtAward.Text.Trim();
            string remarks = txtRemarks.Text.Trim();

            object awardValue = string.IsNullOrWhiteSpace(award)
                ? (object)DBNull.Value
                : award;

            object remarksValue = string.IsNullOrWhiteSpace(remarks)
                ? (object)DBNull.Value
                : remarks;

            string query = @"
        IF EXISTS (
            SELECT 1
            FROM Results
            WHERE RegistrationID = @RegistrationID
        )
        BEGIN
            UPDATE Results
            SET
                Position = @Position,
                AwardTitle = @AwardTitle,
                Score = @Score,
                Remarks = @Remarks
            WHERE RegistrationID = @RegistrationID;
        END
        ELSE
        BEGIN
            INSERT INTO Results
            (
                RegistrationID,
                Position,
                AwardTitle,
                Score,
                Remarks,
                IsPublished,
                PublishedAt
            )
            VALUES
            (
                @RegistrationID,
                @Position,
                @AwardTitle,
                @Score,
                @Remarks,
                0,
                NULL
            );
        END;
    ";

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                            .Value = registrationId;

                        cmd.Parameters.Add("@Position", SqlDbType.Int)
                            .Value = position;

                        cmd.Parameters.Add("@AwardTitle", SqlDbType.VarChar, 50)
                            .Value = awardValue;

                        cmd.Parameters.Add("@Score", SqlDbType.Decimal)
                            .Value = scoreValue;

                        cmd.Parameters["@Score"].Precision = 10;
                        cmd.Parameters["@Score"].Scale = 2;

                        cmd.Parameters.Add("@Remarks", SqlDbType.VarChar, 250)
                            .Value = remarksValue;

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                LoadResults();

                ShowResultMessage(
                    "Result saved successfully!",
                    true);
            }
            catch (Exception)
            {
                ShowResultMessage(
                    "Unable to save the result. Please try again.",
                    false);
            }
        }

        private void TogglePublishResult(GridViewCommandEventArgs e)
        {
            GridViewRow row =
                (GridViewRow)((Control)e.CommandSource).NamingContainer;

            int registrationId =
                Convert.ToInt32(gvAdminResults.DataKeys[row.RowIndex].Value);

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    con.Open();

                    bool isPublished;

                    string checkQuery = @"
                SELECT IsPublished
                FROM Results
                WHERE RegistrationID = @RegistrationID;
            ";

                    using (SqlCommand checkCmd =
                        new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                            .Value = registrationId;

                        object result = checkCmd.ExecuteScalar();

                        if (result == null || result == DBNull.Value)
                        {
                            ShowResultMessage(
                                "Please save the result before publishing.",
                                false);
                            return;
                        }

                        isPublished = Convert.ToBoolean(result);
                    }

                    bool newStatus = !isPublished;

                    string updateQuery = @"
                UPDATE Results
                SET
                    IsPublished = @IsPublished,
                    PublishedAt =
                        CASE
                            WHEN @IsPublished = 1 THEN GETDATE()
                            ELSE NULL
                        END
                WHERE RegistrationID = @RegistrationID;
            ";

                    using (SqlCommand updateCmd =
                        new SqlCommand(updateQuery, con))
                    {
                        updateCmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                            .Value = registrationId;

                        updateCmd.Parameters.Add("@IsPublished", SqlDbType.Bit)
                            .Value = newStatus;

                        updateCmd.ExecuteNonQuery();
                    }

                    LoadResults();

                    ShowResultMessage(
                        newStatus
                            ? "Result published successfully!"
                            : "Result unpublished successfully!",
                        true);
                }
            }
            catch (Exception)
            {
                ShowResultMessage(
                    "Unable to update publication status.",
                    false);
            }
        }

        private void ShowResultMessage(string message, bool success)
        {
            lblResultMessage.Text = Server.HtmlEncode(message);
            lblResultMessage.Visible = true;

            lblResultMessage.ForeColor = success
                ? System.Drawing.Color.Green
                : System.Drawing.Color.Red;
        }
    }
}