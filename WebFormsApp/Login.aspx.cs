using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace WebFormsApp
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Fully reliant on SQL setup. No mock user initialized.
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                ShowError("Please accurately supply your username and password.");
                return;
            }

            var cs = ConfigurationManager.ConnectionStrings["GameStoreDB"];
            string connectionString = cs != null ? cs.ConnectionString : null;

            try
            {
                // Core Execution Point targeting exact ADO.NET implementations
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open(); 

                    string query = "SELECT COUNT(*) FROM Users WHERE Username = @Username AND PasswordHash = @Pass";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Username", username);
                        cmd.Parameters.AddWithValue("@Pass", password);
                        
                        int count = Convert.ToInt32(cmd.ExecuteScalar());

                        if (count > 0)
                        {
                            ValidateAndRedirect(username);
                        }
                        else
                        {
                            ShowError("System could not authenticate your credentials.");
                        }
                    }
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

        private void ValidateAndRedirect(string authenticatedUsername)
        {
            // Activate Global session persistence variable utilized heavily in Shop / Wishlist / Layout
            Session["UserId"] = authenticatedUsername;
            
            // Allow instantaneous application browsing
            Response.Redirect("Store.aspx");
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            litError.Text = message;
        }
    }
}
