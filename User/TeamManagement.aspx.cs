
using System;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Net.Mail;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TechnoPlanet.User
{
    public partial class TeamManagement : Page
    {
        private readonly string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=TechnoPlanetDB;Integrated Security=True;";

        // =========================================
        // PAGE LOAD
        // =========================================

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMyTeams();
            }
        }

        // =========================================
        // LOAD LOGGED-IN USER'S TEAMS
        // =========================================

        private void LoadMyTeams()
        {
            int userID = Convert.ToInt32(Session["UserID"]);

            string query = @"
                SELECT DISTINCT
                    R.RegistrationID,
                    R.TeamName,
                    R.RegistrationStatus,
                    R.RegistrationDate,
                    E.EventName,
                    E.EventDate,
                    E.Venue,
                    (
                        SELECT COUNT(*)
                        FROM TeamMembers TM2
                        WHERE TM2.RegistrationID = R.RegistrationID
                    ) AS MemberCount
                FROM Registrations R
                INNER JOIN Events E
                    ON R.EventID = E.EventID
                INNER JOIN TeamMembers TM
                    ON R.RegistrationID = TM.RegistrationID
                INNER JOIN Users U
                    ON TM.EnrollmentNo = U.EnrollmentNo
                WHERE U.UserID = @UserID
                ORDER BY R.RegistrationDate DESC";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@UserID", SqlDbType.Int).Value = userID;

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    rptTeams.DataSource = dt;
                    rptTeams.DataBind();

                    pnlNoTeams.Visible = dt.Rows.Count == 0;
                }
            }
        }

        // =========================================
        // BIND MEMBERS IN TEAM CARDS
        // =========================================

        protected void rptTeams_ItemDataBound(
            object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem)
            {
                return;
            }

            int registrationID = Convert.ToInt32(
                DataBinder.Eval(e.Item.DataItem, "RegistrationID"));

            Repeater rptMembers =
                (Repeater)e.Item.FindControl("rptMembers");

            string query = @"
                SELECT
                    StudentName,
                    EnrollmentNo,
                    IsLeader
                FROM TeamMembers
                WHERE RegistrationID = @RegistrationID
                ORDER BY IsLeader DESC, MemberID ASC";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                    .Value = registrationID;

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    rptMembers.DataSource = dt;
                    rptMembers.DataBind();
                }
            }
        }

        // =========================================
        // EDIT TEAM BUTTON
        // Matches OnClick="btnEditTeam_Click"
        // =========================================

        protected void btnEditTeam_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            Button btn = sender as Button;

            if (btn == null)
            {
                return;
            }

            int registrationID;

            if (!int.TryParse(btn.CommandArgument, out registrationID))
            {
                return;
            }

            int userID = Convert.ToInt32(Session["UserID"]);

            string query = @"
                SELECT
                    R.RegistrationID,
                    R.TeamName
                FROM Registrations R
                INNER JOIN TeamMembers TM
                    ON R.RegistrationID = TM.RegistrationID
                INNER JOIN Users U
                    ON TM.EnrollmentNo = U.EnrollmentNo
                WHERE R.RegistrationID = @RegistrationID
                  AND U.UserID = @UserID
                  AND TM.IsLeader = 1";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                    .Value = registrationID;

                cmd.Parameters.Add("@UserID", SqlDbType.Int)
                    .Value = userID;

                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        return;
                    }

                    hfRegistrationID.Value =
                        reader["RegistrationID"].ToString();

                    txtTeamName.Text =
                        reader["TeamName"] == DBNull.Value
                        ? ""
                        : reader["TeamName"].ToString();
                }
            }

            LoadEditMembers(registrationID);

            lblEditMessage.Text = "";

            OpenEditModal();
        }

        // =========================================
        // OPEN MODAL
        // =========================================

        private void OpenEditModal()
        {
            pnlEditTeam.Visible = true;
            pnlEditTeam.Style["display"] = "flex";
        }

        // =========================================
        // CLOSE MODAL
        // =========================================

        private void CloseEditModal()
        {
            pnlEditTeam.Visible = false;
            pnlEditTeam.Style["display"] = "none";
        }

        // =========================================
        // LOAD EDITABLE MEMBERS
        // =========================================

        private void LoadEditMembers(int registrationID)
        {
            string query = @"
                SELECT
                    MemberID,
                    StudentName,
                    EnrollmentNo,
                    Email,
                    Phone,
                    CollegeName,
                    IsLeader
                FROM TeamMembers
                WHERE RegistrationID = @RegistrationID
                ORDER BY IsLeader DESC, MemberID ASC";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                    .Value = registrationID;

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    rptEditMembers.DataSource = dt;
                    rptEditMembers.DataBind();
                }
            }
        }

        // =========================================
        // EDIT MEMBER REPEATER
        // =========================================

        protected void rptEditMembers_ItemDataBound(
            object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item &&
                e.Item.ItemType != ListItemType.AlternatingItem)
            {
                return;
            }

            TextBox txtEnrollment =
                (TextBox)e.Item.FindControl("txtEnrollment");

            if (txtEnrollment != null)
            {
                txtEnrollment.ReadOnly = true;
            }
        }

        // =========================================
        // CANCEL EDIT
        // =========================================

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            CloseEditModal();
            lblEditMessage.Text = "";
        }

        // =========================================
        // SAVE TEAM
        // =========================================

        protected void btnSaveTeam_Click(object sender, EventArgs e)
        {
            OpenEditModal();

            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int userID = Convert.ToInt32(Session["UserID"]);

            int registrationID;

            if (!int.TryParse(
                hfRegistrationID.Value,
                out registrationID))
            {
                lblEditMessage.Text = "Invalid registration.";
                return;
            }

            string teamName = txtTeamName.Text.Trim();

            if (teamName.Length > 100)
            {
                lblEditMessage.Text =
                    "Team name cannot exceed 100 characters.";
                return;
            }

            // Verify team leader ownership.

            string ownerQuery = @"
                SELECT COUNT(*)
                FROM TeamMembers TM
                INNER JOIN Users U
                    ON TM.EnrollmentNo = U.EnrollmentNo
                WHERE TM.RegistrationID = @RegistrationID
                  AND U.UserID = @UserID
                  AND TM.IsLeader = 1";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(ownerQuery, con))
            {
                cmd.Parameters.Add("@RegistrationID", SqlDbType.Int)
                    .Value = registrationID;

                cmd.Parameters.Add("@UserID", SqlDbType.Int)
                    .Value = userID;

                con.Open();

                if (Convert.ToInt32(cmd.ExecuteScalar()) == 0)
                {
                    lblEditMessage.Text =
                        "You are not authorized to edit this team.";
                    return;
                }
            }

            // Collect member details.

            List<MemberEdit> members = new List<MemberEdit>();
            HashSet<int> memberIDs = new HashSet<int>();

            foreach (RepeaterItem item in rptEditMembers.Items)
            {
                HiddenField hfMemberID =
                    (HiddenField)item.FindControl("hfMemberID");

                TextBox txtName =
                    (TextBox)item.FindControl("txtMemberName");

                TextBox txtEmail =
                    (TextBox)item.FindControl("txtEmail");

                TextBox txtPhone =
                    (TextBox)item.FindControl("txtPhone");

                TextBox txtCollege =
                    (TextBox)item.FindControl("txtCollege");

                if (hfMemberID == null ||
                    txtName == null ||
                    txtEmail == null ||
                    txtPhone == null ||
                    txtCollege == null)
                {
                    lblEditMessage.Text =
                        "Unable to read member information.";
                    return;
                }

                int memberID;

                if (!int.TryParse(hfMemberID.Value, out memberID) ||
                    !memberIDs.Add(memberID))
                {
                    lblEditMessage.Text =
                        "Invalid team member information.";
                    return;
                }

                MemberEdit member = new MemberEdit();

                member.MemberID = memberID;
                member.Name = txtName.Text.Trim();
                member.Email = txtEmail.Text.Trim();
                member.Phone = txtPhone.Text.Trim();
                member.College = txtCollege.Text.Trim();

                // Required fields.

                if (member.Name.Length == 0 ||
                    member.Email.Length == 0 ||
                    member.Phone.Length == 0 ||
                    member.College.Length == 0)
                {
                    lblEditMessage.Text =
                        "All member fields are required.";
                    return;
                }

                // Length validation.

                if (member.Name.Length > 100 ||
                    member.Email.Length > 100 ||
                    member.Phone.Length > 15 ||
                    member.College.Length > 150)
                {
                    lblEditMessage.Text =
                        "One or more fields exceed the allowed length.";
                    return;
                }

                // Email validation.

                try
                {
                    MailAddress address =
                        new MailAddress(member.Email);

                    if (address.Address != member.Email)
                    {
                        lblEditMessage.Text =
                            "Enter a valid email address.";
                        return;
                    }
                }
                catch
                {
                    lblEditMessage.Text =
                        "Enter a valid email address.";
                    return;
                }

                members.Add(member);
            }

            if (members.Count == 0)
            {
                lblEditMessage.Text =
                    "No team members were found.";
                return;
            }

            // =====================================
            // DATABASE TRANSACTION
            // =====================================

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                using (SqlTransaction transaction = con.BeginTransaction())
                {
                    try
                    {
                        // Update team name.

                        string updateTeam = @"
                            UPDATE Registrations
                            SET TeamName = @TeamName
                            WHERE RegistrationID = @RegistrationID";

                        using (SqlCommand cmd = new SqlCommand(
                            updateTeam, con, transaction))
                        {
                            cmd.Parameters.Add(
                                "@TeamName", SqlDbType.NVarChar, 100)
                                .Value = string.IsNullOrWhiteSpace(teamName)
                                ? (object)DBNull.Value
                                : teamName;

                            cmd.Parameters.Add(
                                "@RegistrationID", SqlDbType.Int)
                                .Value = registrationID;

                            cmd.ExecuteNonQuery();
                        }

                        // Update member details.

                        string updateMember = @"
                            UPDATE TeamMembers
                            SET
                                StudentName = @Name,
                                Email = @Email,
                                Phone = @Phone,
                                CollegeName = @College
                            WHERE MemberID = @MemberID
                              AND RegistrationID = @RegistrationID";

                        foreach (MemberEdit member in members)
                        {
                            using (SqlCommand cmd = new SqlCommand(
                                updateMember, con, transaction))
                            {
                                cmd.Parameters.Add(
                                    "@Name", SqlDbType.NVarChar, 100)
                                    .Value = member.Name;

                                cmd.Parameters.Add(
                                    "@Email", SqlDbType.NVarChar, 100)
                                    .Value = member.Email;

                                cmd.Parameters.Add(
                                    "@Phone", SqlDbType.NVarChar, 15)
                                    .Value = member.Phone;

                                cmd.Parameters.Add(
                                    "@College", SqlDbType.NVarChar, 150)
                                    .Value = member.College;

                                cmd.Parameters.Add(
                                    "@MemberID", SqlDbType.Int)
                                    .Value = member.MemberID;

                                cmd.Parameters.Add(
                                    "@RegistrationID", SqlDbType.Int)
                                    .Value = registrationID;

                                int affected = cmd.ExecuteNonQuery();

                                if (affected != 1)
                                {
                                    throw new Exception(
                                        "A member could not be updated.");
                                }
                            }
                        }

                        transaction.Commit();

                        CloseEditModal();

                        LoadMyTeams();
                    }
                    catch
                    {
                        transaction.Rollback();

                        lblEditMessage.Text =
                            "Unable to save changes. Please try again.";
                    }
                }
            }
        }

        // =========================================
        // MEMBER MODEL
        // =========================================

        private class MemberEdit
        {
            public int MemberID { get; set; }
            public string Name { get; set; }
            public string Email { get; set; }
            public string Phone { get; set; }
            public string College { get; set; }
        }
    }
}
