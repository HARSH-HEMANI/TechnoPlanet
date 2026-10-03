using System;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Collections.Generic;

namespace TechnoPlanet
{
    public partial class RegisterEvent : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=(localdb)\MSSQLLocalDB;
              Initial Catalog=TechnoPlanetDB;
              Integrated Security=True;";

        private class MemberInfo
        {
            public string Name { get; set; }
            public string Enrollment { get; set; }
            public string Email { get; set; }
            public string Phone { get; set; }
            public string College { get; set; }
        }

        //MemberInfo is a class that represents the details of a team participant.
        //It demonstrates encapsulation by grouping related properties into a single unit,
        //and abstraction by representing a participant through a simple object.
        //The properties use getters and setters to access and modify the data.
        //Inheritance and polymorphism are not explicitly used in this class.

        private bool AddOptionalMember(
    List<MemberInfo> members,
    string name,
    string enrollment,
    string email,
    string phone,
    string college,
    int memberNumber)
        {
            name = name.Trim();
            enrollment = enrollment.Trim();
            email = email.Trim();
            phone = phone.Trim();
            college = college.Trim();

            // If all fields are blank, skip this optional member
            if (string.IsNullOrWhiteSpace(name) &&
                string.IsNullOrWhiteSpace(enrollment) &&
                string.IsNullOrWhiteSpace(email) &&
                string.IsNullOrWhiteSpace(phone) &&
                string.IsNullOrWhiteSpace(college))
            {
                return true;
            }

            // If any field is entered, all fields are required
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

            if (!Regex.IsMatch(enrollment, @"^[A-Za-z0-9]+$"))
            {
                ShowValidationError(
                    "Team Member " + memberNumber +
                    " enrollment number must contain only letters and numbers.");

                return false;
            }

            if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                ShowValidationError(
                    "Enter a valid email for Team Member " +
                    memberNumber + ".");

                return false;
            }

            if (!Regex.IsMatch(phone, @"^[0-9]{10,15}$"))
            {
                ShowValidationError(
                    "Team Member " + memberNumber +
                    " phone number must contain 10 to 15 digits.");

                return false;
            }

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

            //What this method does :         
            //All additional fields blank → skips that member.     
            //Some fields filled, others blank → displays an error.    
            //Invalid enrollment, email, or phone → rejects the entry.      
            //Complete valid details → adds the participant to our List<MemberInfo>.

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSelectedEvent();
            }
        }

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
            {
                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@EventID", SqlDbType.Int).Value =
                        eventId;

                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblSelectedEvent.Text =
                                Server.HtmlEncode(
                                    reader["EventName"].ToString());

                            lblParticipationType.Text =
                                Server.HtmlEncode(
                                    reader["ParticipationType"].ToString());
                            int teamSize = Convert.ToInt32(reader["TeamSize"]);

                            bool isTeamEvent =
                                string.Equals(
                                    reader["ParticipationType"].ToString(),
                                    "Team",
                                    StringComparison.OrdinalIgnoreCase);

                            // Show additional member fields according to team size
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
        }

        protected void btnSubmitRegistration_Click(object sender, EventArgs e)
        {
            lblServerMessage.Visible = false;

            Page.Validate("Registration");

            if (!Page.IsValid)
            {
                return;
            }

            string name = txtStudentName.Text.Trim();
            string enrollment = txtEnrollmentNo.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string college = txtCollegeName.Text.Trim();
            string teamName = txtTeamName.Text.Trim();

            // C# server-side validation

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

            if (!Regex.IsMatch(email,
                @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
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

                    // Verify event and get participation type
                    string eventQuery = @"
                        SELECT ParticipationType
                        FROM Events
                        WHERE EventID = @EventID;";

                    string participationType;

                    using (SqlCommand eventCmd =
                        new SqlCommand(eventQuery, con))
                    {
                        eventCmd.Parameters.Add(
                            "@EventID", SqlDbType.Int).Value = eventId;

                        object result = eventCmd.ExecuteScalar();

                        if (result == null)
                        {
                            ShowValidationError(
                                "Selected event does not exist.");
                            return;
                        }

                        participationType = result.ToString();
                    }

                    // Check whether participant already registered for this event

                    string duplicateQuery = @"
                                  SELECT COUNT(*)
                                  FROM Registrations r
                                  INNER JOIN TeamMembers tm
                                      ON r.RegistrationID = tm.RegistrationID
                                  WHERE r.EventID = @EventID
                                    AND tm.EnrollmentNo = @EnrollmentNo;";

                    using (SqlCommand duplicateCmd =
                        new SqlCommand(duplicateQuery, con))
                    {
                        duplicateCmd.Parameters.Add(
                            "@EventID", SqlDbType.Int).Value = eventId;

                        duplicateCmd.Parameters.Add(
                            "@EnrollmentNo", SqlDbType.NVarChar, 30).Value =
                            enrollment;

                        int existingRegistration =
                            Convert.ToInt32(duplicateCmd.ExecuteScalar());

                        if (existingRegistration > 0)
                        {
                            ShowValidationError(
                                "You have already registered for this event.");

                            return;
                        }
                    }


                    bool isTeamEvent =
                        string.Equals(
                            participationType,
                            "Team",
                            StringComparison.OrdinalIgnoreCase);

                    if (isTeamEvent &&
                        string.IsNullOrWhiteSpace(teamName))
                    {
                        ShowValidationError(
                            "Team name is required for team events.");
                        return;
                    }

                    if (!isTeamEvent)
                    {
                        teamName = null;
                    }

                    using (SqlTransaction transaction =
                        con.BeginTransaction())
                    {
                        try
                        {
                            // Step 1: Insert registration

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
                                    "@EventID",
                                    SqlDbType.Int).Value = eventId;

                                cmd.Parameters.Add(
                                    "@TeamName",
                                    SqlDbType.NVarChar,
                                    100).Value =
                                    (object)teamName ?? DBNull.Value;

                                registrationId =
                                    Convert.ToInt32(
                                        cmd.ExecuteScalar());
                            }

                            // Step 2: Insert participant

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

                            using (SqlCommand cmd =
                                new SqlCommand(
                                    memberQuery,
                                    con,
                                    transaction))
                            {
                                cmd.Parameters.Add(
                                    "@RegistrationID",
                                    SqlDbType.Int).Value =
                                    registrationId;

                                cmd.Parameters.Add(
                                    "@StudentName",
                                    SqlDbType.NVarChar,
                                    100).Value = name;

                                cmd.Parameters.Add(
                                    "@EnrollmentNo",
                                    SqlDbType.NVarChar,
                                    30).Value = enrollment;

                                cmd.Parameters.Add(
                                    "@Email",
                                    SqlDbType.NVarChar,
                                    100).Value = email;

                                cmd.Parameters.Add(
                                    "@Phone",
                                    SqlDbType.NVarChar,
                                    15).Value = phone;

                                cmd.Parameters.Add(
                                    "@CollegeName",
                                    SqlDbType.NVarChar,
                                    150).Value = college;

                                cmd.Parameters.Add(
                                    "@IsLeader",
                                    SqlDbType.Bit).Value = true;

                                cmd.ExecuteNonQuery();
                            }

                            // Both inserts succeeded
                            transaction.Commit();

                            lblServerMessage.Text =
                                "Registration completed successfully!";

                            lblServerMessage.Visible = true;

                            lblServerMessage.ForeColor =
                                System.Drawing.Color.Green;
                        }
                        catch
                        {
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

        private void ShowValidationError(string message)
        {
            lblServerMessage.Text = Server.HtmlEncode(message);
            lblServerMessage.Visible = true;
            lblServerMessage.ForeColor =
                System.Drawing.Color.Red;
        }

        private void ShowInvalidEvent()
        {
            lblSelectedEvent.Text = "Invalid Event Selection";
            lblParticipationType.Text = "Unavailable";

            btnSubmitRegistration.Enabled = false;
        }
    }
}