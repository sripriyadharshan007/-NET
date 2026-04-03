using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace WebFormsApp
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Fully reliant on SQL setup.
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;
            string confirm = txtConfirmPassword.Text;

            // Simple Field Validation
            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowError("All fields are strictly required.");
                return;
            }

            if (password != confirm)
            {
                ShowError("Passwords do not match. Please verify.");
                return;
            }

            var cs = ConfigurationManager.ConnectionStrings["GameStoreDB"];
            string connectionString = cs != null ? cs.ConnectionString : null;

            try
            {
                // Try genuine SQL Server Execution
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open(); // Connection Test

                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Username = @Username OR Email = @Email";
                    using (SqlCommand cmdCheck = new SqlCommand(checkQuery, conn))
                    {
                        cmdCheck.Parameters.AddWithValue("@Username", username);
                        cmdCheck.Parameters.AddWithValue("@Email", email);
                        int count = Convert.ToInt32(cmdCheck.ExecuteScalar());

                        if (count > 0)
                        {
                            ShowError("The Username or Email is already registered with us.");
                            return;
                        }
                    }

                    // Perform Insertion
                    string query = "INSERT INTO Users (Username, Email, PasswordHash) VALUES (@Username, @Email, @Pass)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Username", username);
                        cmd.Parameters.AddWithValue("@Email", email);
                        // Mocking Hash storage locally out of purely simulation scope - realistic logic handles hashes explicitly
                        cmd.Parameters.AddWithValue("@Pass", password); 
                        
                        cmd.ExecuteNonQuery();
                    }
                    
                    ProcessSuccess(username);
                }
            }
            catch (SqlException ex)
            {
                ShowError("Database Error: " + ex.Message);
            }
            catch (Exception ex)
            {
                ShowError("Server Error: " + ex.Message);
            }
        }

        private void ProcessSuccess(string username)
        {
            pnlError.Visible = false;
            pnlSuccess.Visible = true;
            litSuccess.Text = "Registration absolutely successful! Transitioning to secure Login portal...";

            // Redirect smoothly utilizing JS to maintain illusion
            string script = "setTimeout(function() { window.location = 'Login.aspx'; }, 2000);";
            ClientScript.RegisterStartupScript(this.GetType(), "redirect", script, true);
        }

        private void ShowError(string message)
        {
            pnlSuccess.Visible = false;
            pnlError.Visible = true;
            litError.Text = message;
        }
    }
}
