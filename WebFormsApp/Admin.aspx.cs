using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormsApp
{
    [Serializable]
    public class AdminGameModel
    {
        public int Id { get; set; }
        public string Title { get; set; }
        public string Genre { get; set; }
        public decimal Price { get; set; }
        public int Discount { get; set; } // Percentage integer 0-100
        public double Rating { get; set; }
        public string ImageUrl { get; set; }
    }

    public partial class Admin : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // --- SECURITY AND ROLES AUTHORIZATION ---
            string currentRole = Session["Role"] as string;
            string currentUserId = Session["UserId"] as string;

            // Restrict Access completely: In this application we expect Username 'Admin'
            if (currentUserId != "Admin" && currentRole != "Admin")
            {
                // Unauthorized user. Kick to Auth gateway securely.
                Response.Redirect("Login.aspx"); 
            }

            if (!IsPostBack)
            {
                InitializeAdminCatalog();
                BindGrid();
            }
        }

        private void InitializeAdminCatalog()
        {
            if (Session["AdminCatalog"] == null)
            {
                // Simulated global dataset that can be altered live
                List<AdminGameModel> mockCatalog = new List<AdminGameModel>
                {
                    new AdminGameModel { Id = 1, Title = "Cyber Nexus 2077", Genre = "RPG", Price = 59.99m, Discount = 0, Rating = 4.8 },
                    new AdminGameModel { Id = 2, Title = "Elden Chronicles", Genre = "RPG", Price = 49.99m, Discount = 15, Rating = 4.9 },
                    new AdminGameModel { Id = 3, Title = "Galactic Odyssey", Genre = "Action / Adventure", Price = 39.99m, Discount = 0, Rating = 4.5 },
                    new AdminGameModel { Id = 4, Title = "Grand Theft Auto VI", Genre = "Action / Adventure", Price = 69.99m, Discount = 0, Rating = 5.0 }
                };
                Session["AdminCatalog"] = mockCatalog;
            }
        }

        private void BindGrid()
        {
            var catalog = Session["AdminCatalog"] as List<AdminGameModel>;
            if (catalog != null)
            {
                gvGames.DataSource = catalog;
                gvGames.DataBind();
            }
        }

        protected void btnAddGame_Click(object sender, EventArgs e)
        {
            // Input Acquisition
            string title = txtAddTitle.Text.Trim();
            string genre = ddlAddGenre.SelectedValue;
            string imageUri = txtAddImg.Text.Trim();
            
            // Validation
            if (string.IsNullOrEmpty(title))
            {
                ShowMessage("Game Title is absolutely required.", false);
                return;
            }

            decimal price = 0;
            decimal.TryParse(txtAddPrice.Text, out price);

            int discount = 0;
            int.TryParse(txtAddDiscount.Text, out discount);

            // DB Insert Simulator Phase (Typically ADO.NET INSERT INTO...)
            var catalog = Session["AdminCatalog"] as List<AdminGameModel> ?? new List<AdminGameModel>();
            
            // Auto-increment Identity calculation
            int newId = catalog.Count > 0 ? catalog.Max(g => g.Id) + 1 : 1;
            
            catalog.Add(new AdminGameModel
            {
                Id = newId,
                Title = title,
                Genre = genre,
                Price = price,
                Discount = discount,
                Rating = 0.0,
                ImageUrl = imageUri
            });

            Session["AdminCatalog"] = catalog; // Save state
            
            // Clear input fields
            txtAddTitle.Text = "";
            txtAddPrice.Text = "";
            txtAddDiscount.Text = "";
            txtAddImg.Text = "";
            
            BindGrid();
            ShowMessage(string.Format("SUCCESS! Inserted '{0}' into global database.", title), true);
        }

        // ASP.NET GridView Default Event Mappings
        protected void gvGames_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvGames.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvGames_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvGames.EditIndex = -1;
            BindGrid();
        }

        protected void gvGames_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(gvGames.DataKeys[e.RowIndex].Value);
            
            GridViewRow row = gvGames.Rows[e.RowIndex];
            TextBox tbTitle = row.FindControl("txtGridTitle") as TextBox;
            string title = tbTitle != null ? tbTitle.Text : null;
            TextBox tbGenre = row.FindControl("txtGridGenre") as TextBox;
            string genre = tbGenre != null ? tbGenre.Text : null;
            TextBox tbPrice = row.FindControl("txtGridPrice") as TextBox;
            string priceStr = tbPrice != null ? tbPrice.Text : null;
            TextBox tbDiscount = row.FindControl("txtGridDiscount") as TextBox;
            string discountStr = tbDiscount != null ? tbDiscount.Text : null;

            decimal price = 0; 
            decimal.TryParse(priceStr, out price);
            
            int discount = 0; 
            int.TryParse(discountStr, out discount);

            // Fetch and Update
            var catalog = Session["AdminCatalog"] as List<AdminGameModel>;
            if (catalog != null)
            {
                var game = catalog.FirstOrDefault(g => g.Id == id);
                if (game != null)
                {
                    game.Title = title;
                    game.Genre = genre;
                    game.Price = price;
                    game.Discount = discount;
                    
                    Session["AdminCatalog"] = catalog; // Store modified array 
                    gvGames.EditIndex = -1;
                    BindGrid();
                    
                    ShowMessage(string.Format("Successfully updated parameters for Game ID {0}.", id), true);
                }
            }
        }

        protected void gvGames_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvGames.DataKeys[e.RowIndex].Value);

            // Execute Delete operation securely
            var catalog = Session["AdminCatalog"] as List<AdminGameModel>;
            if (catalog != null)
            {
                var game = catalog.FirstOrDefault(g => g.Id == id);
                if (game != null)
                {
                    catalog.Remove(game);
                    Session["AdminCatalog"] = catalog;
                    BindGrid();
                    ShowMessage(string.Format("Data Record Erased: '{0}' has been permanently deleted from database.", game.Title), true);
                }
            }
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            pnlMessage.Visible = true;
            pnlMessage.CssClass = isSuccess ? "msg-panel msg-success" : "msg-panel msg-error";
            litMessage.Text = msg;
        }
    }
}
