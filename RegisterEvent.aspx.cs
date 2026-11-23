
using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace TechnoPlanet
{
    public partial class RegisterEvent : System.Web.UI.Page
    {
        // Connection string used to connect to the TechnoPlanet database.
        private readonly string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;
              Initial Catalog=TechnoPlanetDB;
              Integrated Security=True;";

        // Represents one participant's details.
        // This class groups related data into a single object.
        private class MemberInfo
        {
            public string Name { get; set; }
            public string Enrollment { get; set; }
            public string Email { get; set; }
            public string Phone { get; set; }
            public string College { get; set; }
        }

        protected void Page_PreInit(object sender, EventArgs e)
        {
            if (Session["UserID"] != null && Session["UserRole"] != null)
            {
                string role = Session["UserRole"].ToString();
                if (role == "Student" || role == "Coordinator")
                {
                    this.MasterPageFile = "~/User/Participant.Master";
                }
            }
        }

        // Runs when the page is loaded.
        // IsPostBack prevents reloading event information when the form is submitted.
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                bool isLoggedIn = Session["UserID"] != null;
                string eventsUrl = isLoggedIn
                    ? ResolveUrl("~/User/ParticipantEvents.aspx")
                    : ResolveUrl("~/Events.aspx");

                lnkBackRegistration.NavigateUrl = eventsUrl;
                lnkModalClose.NavigateUrl = eventsUrl;
                lnkModalDone.NavigateUrl = eventsUrl;

                // Optional: Auto-fill leader name & email for logged-in participants
                if (isLoggedIn)
                {
                    if (Session["FullName"] != null)
                        txtStudentName.Text = Session["FullName"].ToString();

                    if (Session["Email"] != null)
                        txtEmail.Text = Session["Email"].ToString();
                }

                LoadSelectedEvent();
            }
        }

        // Gets event details using the EventID from the URL.
        // Also decides how many additional member panels should be visible.
        private void LoadSelectedEvent()
        {
            int eventId;

            if (!int.TryParse(Request.QueryString["EventID"], out eventId)
                || eventId <= 0)
            {
                ShowInvalidEvent();
                return;
            }

            string query = @"
                SELECT EventName, ParticipationType, TeamSize
                FROM Events
                WHERE EventID = @EventID;";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@EventID", SqlDbType.Int).Value = eventId;

                con.Open();

                // Check whether new registrations are enabled.
                string settingsQuery = @"
    SELECT TOP 1 RegistrationEnabled
    FROM PortalSettings
    ORDER BY SettingID;";

                using (SqlCommand settingsCmd =
                    new SqlCommand(settingsQuery, con))
                {
                    object registrationStatus = settingsCmd.ExecuteScalar();

                    // Block registration if settings are missing or disabled.
                    if (registrationStatus == null ||
                        registrationStatus == DBNull.Value ||
                        !Convert.ToBoolean(registrationStatus))
                    {
                        ShowValidationError(
                            "New registrations are currently closed. Please try again later.");

                        return;
                    }
                }

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        lblSelectedEvent.Text =
                            Server.HtmlEncode(reader["EventName"].ToString());

                        string participationType =
                            reader["ParticipationType"].ToString();

                        lblParticipationType.Text =
                            Server.HtmlEncode(participationType);

                        int teamSize = Convert.ToInt32(reader["TeamSize"]);

                        bool isTeamEvent =
                            string.Equals(
                                participationType,
                                "Team",
                                StringComparison.OrdinalIgnoreCase);

                        // TeamSize includes the leader.
                        pnlMember2.Visible = isTeamEvent && teamSize >= 2;
                        pnlMember3.Visible = isTeamEvent && teamSize >= 3;
                        pnlMember4.Visible = isTeamEvent && teamSize >= 4;
                    }
                    else
                    {
                        ShowInvalidEvent();
                    }
                }
            }
        }

        // Validates an optional team member.
        // If all fields are blank, the member is skipped.
        // If any field is entered, all fields must be completed.
        private bool AddOptionalMember(
            List<MemberInfo> members,
            TextBox nameBox,
            TextBox enrollmentBox,
            TextBox emailBox,
            TextBox phoneBox,
            TextBox collegeBox,
            int memberNumber)
        {
            string name = nameBox.Text.Trim();
            string enrollment = enrollmentBox.Text.Trim();
            string email = emailBox.Text.Trim();
            string phone = phoneBox.Text.Trim();
            string college = collegeBox.Text.Trim();

            // Check whether the entire optional member section is empty.
            if (string.IsNullOrWhiteSpace(name) &&
                string.IsNullOrWhiteSpace(enrollment) &&
                string.IsNullOrWhiteSpace(email) &&
                string.IsNullOrWhiteSpace(phone) &&
                string.IsNullOrWhiteSpace(college))
            {
                return true;
            }

            // Reject incomplete participant details.
            if (string.IsNullOrWhiteSpace(name) ||
                string.IsNullOrWhiteSpace(enrollment) ||
                string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(phone) ||
                string.IsNullOrWhiteSpace(college))
            {
                ShowValidationError(
                    "Please complete all details for Team Member " +
                    memberNumber + ".");

                return false;
            }

            // Enrollment number may contain only letters and digits.
            if (!Regex.IsMatch(enrollment, @"^[A-Za-z0-9]+$"))
            {
                ShowValidationError(
                    "Team Member " + memberNumber +
                    " enrollment number must contain only letters and numbers.");

                return false;
            }

            // Basic email format validation.
            if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                ShowValidationError(
                    "Enter a valid email for Team Member " +
                    memberNumber + ".");

                return false;
            }

            // Phone number must contain 10 to 15 digits.
            if (!Regex.IsMatch(phone, @"^[0-9]{10,15}$"))
            {
                ShowValidationError(
                    "Team Member " + memberNumber +
                    " phone number must contain 10 to 15 digits.");

                return false;
            }

            // Store validated details as one MemberInfo object.
            members.Add(new MemberInfo
            {
                Name = name,
                Enrollment = enrollment,
                Email = email,
                Phone = phone,
                College = college
            });

            return true;
        }

        // Checks whether an enrollment number already exists
        // for the selected event.
        private bool IsAlreadyRegistered(
            SqlConnection con,
            int eventId,
            string enrollment)
        {
            string query = @"
                SELECT COUNT(*)
                FROM Registrations r
                INNER JOIN TeamMembers tm
                    ON r.RegistrationID = tm.RegistrationID
                WHERE r.EventID = @EventID
                  AND UPPER(tm.EnrollmentNo) = UPPER(@EnrollmentNo);";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@EventID", SqlDbType.Int).Value =
                    eventId;

                cmd.Parameters.Add(
                    "@EnrollmentNo",
                    SqlDbType.NVarChar,
                    30).Value = enrollment;

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                return count > 0;
            }
        }

        // Inserts one participant using the same SQL command.
        // IsLeader distinguishes the leader from other members.
        private void InsertMember(
            SqlCommand cmd,
            int registrationId,
            MemberInfo member,
            bool isLeader)
        {
            cmd.Parameters["@RegistrationID"].Value = registrationId;
            cmd.Parameters["@StudentName"].Value = member.Name;
            cmd.Parameters["@EnrollmentNo"].Value = member.Enrollment;
            cmd.Parameters["@Email"].Value = member.Email;
            cmd.Parameters["@Phone"].Value = member.Phone;
            cmd.Parameters["@CollegeName"].Value = member.College;
            cmd.Parameters["@IsLeader"].Value = isLeader;

            cmd.ExecuteNonQuery();
        }

        // Executes when the user clicks Submit Registration.
        protected void btnSubmitRegistration_Click(object sender, EventArgs e)
        {
            lblServerMessage.Visible = false;

            // Run ASP.NET validators belonging to this form.
            Page.Validate("Registration");

            if (!Page.IsValid)
            {
                return;
            }

            // Read and trim leader details.
            string name = txtStudentName.Text.Trim();
            string enrollment = txtEnrollmentNo.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string college = txtCollegeName.Text.Trim();
            string teamName = txtTeamName.Text.Trim();

            // Additional server-side validation for the leader.
            if (string.IsNullOrWhiteSpace(name))
            {
                ShowValidationError("Full name is required.");
                return;
            }

            if (string.IsNullOrWhiteSpace(enrollment))
            {
                ShowValidationError("Enrollment number is required.");
                return;
            }

            if (!Regex.IsMatch(enrollment, @"^[A-Za-z0-9]+$"))
            {
                ShowValidationError(
                    "Enrollment number can contain only letters and numbers.");
                return;
            }

            if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                ShowValidationError("Enter a valid email address.");
                return;
            }

            if (!Regex.IsMatch(phone, @"^[0-9]{10,15}$"))
            {
                ShowValidationError(
                    "Phone number must contain 10 to 15 digits.");
                return;
            }

            if (string.IsNullOrWhiteSpace(college))
            {
                ShowValidationError("College name is required.");
                return;
            }

            // Read EventID from the URL.
            int eventId;

            if (!int.TryParse(Request.QueryString["EventID"], out eventId)
                || eventId <= 0)
            {
                ShowValidationError("Invalid event selection.");
                return;
            }

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    con.Open();

                    // Fetch event type and maximum team size from the database.
                    string eventQuery = @"
                        SELECT ParticipationType, TeamSize
                        FROM Events
                        WHERE EventID = @EventID;";

                    string participationType;
                    int maxTeamSize;

                    using (SqlCommand eventCmd =
                        new SqlCommand(eventQuery, con))
                    {
                        eventCmd.Parameters.Add(
                            "@EventID", SqlDbType.Int).Value = eventId;

                        using (SqlDataReader reader = eventCmd.ExecuteReader())
                        {
                            if (!reader.Read())
                            {
                                ShowValidationError(
                                    "Selected event does not exist.");
                                return;
                            }

                            participationType =
                                reader["ParticipationType"].ToString();

                            maxTeamSize =
                                Convert.ToInt32(reader["TeamSize"]);
                        }
                    }

                    bool isTeamEvent =
                        string.Equals(
                            participationType,
                            "Team",
                            StringComparison.OrdinalIgnoreCase);

                    // Team events must have a team name.
                    if (isTeamEvent &&
                        string.IsNullOrWhiteSpace(teamName))
                    {
                        ShowValidationError(
                            "Team name is required for team events.");
                        return;
                    }

                    // Store all additional participants here.
                    List<MemberInfo> additionalMembers =
                        new List<MemberInfo>();

                    if (isTeamEvent)
                    {
                        // Validate each visible member section.
                        if (pnlMember2.Visible &&
                            !AddOptionalMember(
                                additionalMembers,
                                txtMember2Name,
                                txtMember2Enrollment,
                                txtMember2Email,
                                txtMember2Phone,
                                txtMember2College,
                                2))
                        {
                            return;
                        }

                        if (pnlMember3.Visible &&
                            !AddOptionalMember(
                                additionalMembers,
                                txtMember3Name,
                                txtMember3Enrollment,
                                txtMember3Email,
                                txtMember3Phone,
                                txtMember3College,
                                3))
                        {
                            return;
                        }

                        if (pnlMember4.Visible &&
                            !AddOptionalMember(
                                additionalMembers,
                                txtMember4Name,
                                txtMember4Enrollment,
                                txtMember4Email,
                                txtMember4Phone,
                                txtMember4College,
                                4))
                        {
                            return;
                        }

                        // Team size includes the leader.
                        int totalMembers = 1 + additionalMembers.Count;

                        if (totalMembers < 2)
                        {
                            ShowValidationError(
                                "Team events require at least 2 participants, including the team leader.");
                            return;
                        }

                        if (totalMembers > maxTeamSize)
                        {
                            ShowValidationError(
                                "This event allows a maximum of " +
                                maxTeamSize + " participants per team.");
                            return;
                        }
                    }

                    // Create one list containing leader and all additional members.
                    // This avoids declaring or building the same list twice.
                    List<string> allEnrollments = new List<string>();

                    allEnrollments.Add(enrollment);

                    foreach (MemberInfo member in additionalMembers)
                    {
                        allEnrollments.Add(member.Enrollment);
                    }

                    // HashSet checks duplicate enrollment numbers within this team.
                    // StringComparer.OrdinalIgnoreCase makes comparison case-insensitive.
                    HashSet<string> uniqueEnrollments =
                        new HashSet<string>(StringComparer.OrdinalIgnoreCase);

                    foreach (string participantEnrollment in allEnrollments)
                    {
                        if (!uniqueEnrollments.Add(participantEnrollment))
                        {
                            ShowValidationError(
                                "Duplicate enrollment numbers are not allowed within a team.");
                            return;
                        }
                    }

                    // Check every participant against registrations already in the database.
                    foreach (string participantEnrollment in allEnrollments)
                    {
                        if (IsAlreadyRegistered(
                            con,
                            eventId,
                            participantEnrollment))
                        {
                            ShowValidationError(
                                "Enrollment number " +
                                participantEnrollment +
                                " is already registered for this event.");

                            return;
                        }
                    }

                    // Individual events do not require a team name.
                    if (!isTeamEvent)
                    {
                        teamName = null;
                    }

                    // Transaction ensures registration and all participant rows
                    // are saved together, or none are saved if an insert fails.
                    using (SqlTransaction transaction = con.BeginTransaction())
                    {
                        try
                        {
                            // Step 1: Create the registration record.
                            string registrationQuery = @"
                                INSERT INTO Registrations
                                    (EventID, TeamName)
                                VALUES
                                    (@EventID, @TeamName);

                                SELECT CAST(SCOPE_IDENTITY() AS INT);";

                            int registrationId;

                            using (SqlCommand cmd =
                                new SqlCommand(
                                    registrationQuery,
                                    con,
                                    transaction))
                            {
                                cmd.Parameters.Add(
                                    "@EventID", SqlDbType.Int).Value = eventId;

                                cmd.Parameters.Add(
                                    "@TeamName",
                                    SqlDbType.NVarChar,
                                    100).Value =
                                    (object)teamName ?? DBNull.Value;

                                // Get the ID generated for the new registration.
                                registrationId =
                                    Convert.ToInt32(cmd.ExecuteScalar());
                            }

                            // Step 2: Prepare one reusable command for all participants.
                            string memberQuery = @"
                                INSERT INTO TeamMembers
                                (
                                    RegistrationID,
                                    StudentName,
                                    EnrollmentNo,
                                    Email,
                                    Phone,
                                    CollegeName,
                                    IsLeader
                                )
                                VALUES
                                (
                                    @RegistrationID,
                                    @StudentName,
                                    @EnrollmentNo,
                                    @Email,
                                    @Phone,
                                    @CollegeName,
                                    @IsLeader
                                );";

                            using (SqlCommand memberCmd =
                                new SqlCommand(
                                    memberQuery,
                                    con,
                                    transaction))
                            {
                                // Define SQL parameters once.
                                memberCmd.Parameters.Add(
                                    "@RegistrationID", SqlDbType.Int);

                                memberCmd.Parameters.Add(
                                    "@StudentName", SqlDbType.NVarChar, 100);

                                memberCmd.Parameters.Add(
                                    "@EnrollmentNo", SqlDbType.NVarChar, 30);

                                memberCmd.Parameters.Add(
                                    "@Email", SqlDbType.NVarChar, 100);

                                memberCmd.Parameters.Add(
                                    "@Phone", SqlDbType.NVarChar, 15);

                                memberCmd.Parameters.Add(
                                    "@CollegeName", SqlDbType.NVarChar, 150);

                                memberCmd.Parameters.Add(
                                    "@IsLeader", SqlDbType.Bit);

                                // Convert leader's form values into MemberInfo.
                                MemberInfo leader = new MemberInfo
                                {
                                    Name = name,
                                    Enrollment = enrollment,
                                    Email = email,
                                    Phone = phone,
                                    College = college
                                };

                                // Insert leader with IsLeader = true.
                                InsertMember(
                                    memberCmd,
                                    registrationId,
                                    leader,
                                    true);

                                // Insert remaining members with IsLeader = false.
                                foreach (MemberInfo member in additionalMembers)
                                {
                                    InsertMember(
                                        memberCmd,
                                        registrationId,
                                        member,
                                        false);
                                }
                            }

                            //Commit only after all inserts succeed.
                            transaction.Commit();

                            // Show success modal after database commit.
                            ShowRegistrationSuccess(registrationId, eventId);
                        }
                        catch
                        {
                            // Undo all transaction changes if any insert fails.
                            transaction.Rollback();
                            throw;
                        }
                    }
                }

            }
            catch (Exception)
            {
                ShowValidationError(
                    "Unable to complete registration. Please try again.");
            }
        }

        // Displays a validation message to the user.
        private void ShowValidationError(string message)
        {
            lblServerMessage.Text = Server.HtmlEncode(message);
            lblServerMessage.Visible = true;
            lblServerMessage.ForeColor = System.Drawing.Color.Red;
        }

        // Handles missing or invalid event selections.
        private void ShowInvalidEvent()
        {
            lblSelectedEvent.Text = "Invalid Event Selection";
            lblParticipationType.Text = "Unavailable";

            btnSubmitRegistration.Enabled = false;
        }


        private void ShowRegistrationSuccess(int registrationId, int eventId)
        {
            string query = @"
        SELECT
            E.EventName,
            C.CategoryName,
            E.EventDate,
            E.Venue,
            E.ParticipationFee
        FROM Events E
        INNER JOIN EventCategories C
            ON E.CategoryID = C.CategoryID
        WHERE E.EventID = @EventID;";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@EventID", SqlDbType.Int).Value = eventId;

                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        string eventName = reader["EventName"].ToString();

                        lblSuccessCategory.Text =
                            Server.HtmlEncode(reader["CategoryName"].ToString());

                        lblSuccessHeaderEvent.Text =
                            Server.HtmlEncode(eventName);

                        lblSuccessMessageEvent.Text =
                            Server.HtmlEncode(eventName);

                        lblSuccessEventName.Text =
                            Server.HtmlEncode(eventName);

                        lblSuccessRegistrationID.Text =
                            registrationId.ToString();

                        lblSuccessEventDate.Text =
                            Convert.ToDateTime(reader["EventDate"])
                                .ToString("dd MMM yyyy");

                        lblSuccessVenue.Text =
                            Server.HtmlEncode(reader["Venue"].ToString());

                        lblSuccessFee.Text =
                            "₹" + Convert.ToDecimal(reader["ParticipationFee"])
                                .ToString("N2");
                    }
                }
            }

            pnlSuccessModal.Visible = true;
        }
    }


}