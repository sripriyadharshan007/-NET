using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormsApp
{
    public partial class Store : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string qsSort = Request.QueryString["sort"];
                if (!string.IsNullOrEmpty(qsSort))
                {
                    var ddl = (System.Web.UI.WebControls.DropDownList)Master.FindControl("ddlSortBy");
                    if (ddl != null && ddl.Items.FindByValue(qsSort) != null)
                    {
                        ddl.SelectedValue = qsSort;
                    }
                }

                string category = Request.QueryString["category"];
                if (!string.IsNullOrEmpty(category))
                {
                    txtSearch.Text = category; // Visual cue
                    LoadGames(category, true);
                }
                else
                {
                    LoadGames();
                }
            }
            else
            {
                string target = Request.Form["__EVENTTARGET"];
                if (!string.IsNullOrEmpty(target) && target.Contains("ddlSortBy"))
                {
                    LoadGames(txtSearch.Text.Trim());
                }
            }
        }

        private void LoadGames()
        {
            LoadGames("");
        }

        private void LoadGames(string searchTerm, bool isCategory = false)
        {
            var cs = ConfigurationManager.ConnectionStrings["GameStoreDB"];
            string connectionString = null;
            if (cs != null)
            {
                connectionString = cs.ConnectionString;
            }
            
            try
            {
                // DB Integrated Logic (Will attempt connection when provided with valid connectionString)
                if (string.IsNullOrEmpty(connectionString)) 
                    throw new Exception("Connection string is missing.");

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    // If DB doesn't exist, this throws SqlException triggering the fallback Catch Block cleanly.
                    conn.Open(); 
                    
                    string query = "SELECT Id, Title, Genre, Price, Rating, ImageUrl FROM Games WHERE 1=1";
                    
                    // Simple query generation demo
                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        if (isCategory)
                            query += " AND Genre LIKE @SearchTerm";
                        else
                            query += " AND Title LIKE @SearchTerm";
                    }

                    var ddl = (System.Web.UI.WebControls.DropDownList)Master.FindControl("ddlSortBy");
                    string sortVal = ddl != null ? ddl.SelectedValue : "Popular";
                    if (sortVal == "PriceAsc") query += " ORDER BY Price ASC";
                    else if (sortVal == "PriceDesc") query += " ORDER BY Price DESC";
                    else if (sortVal == "Newest") query += " ORDER BY Id DESC";
                    else if (sortVal == "TopRated") query += " ORDER BY Rating DESC";
                    else query += " ORDER BY Id ASC";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        if (!string.IsNullOrEmpty(searchTerm))
                        {
                            cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            // Purchase Hiding Logic: Exclude games owned by the logged-in user
                            if (Session["UserId"] != null)
                            {
                                string currentUserId = Session["UserId"].ToString();
                                var library = Session["UserLibrary"] as List<LibraryItem> ?? new List<LibraryItem>();
                                var ownedIds = library.Where(l => l.UserId == currentUserId).Select(l => l.GameId).ToList();

                                for (int i = dt.Rows.Count - 1; i >= 0; i--)
                                {
                                    if (ownedIds.Contains(Convert.ToInt32(dt.Rows[i]["Id"])))
                                        dt.Rows.RemoveAt(i);
                                }
                            }
                            
                            rptStoreGames.DataSource = dt;
                            rptStoreGames.DataBind();
                            pnlDbStatus.Visible = false;
                            
                            lblNoResults.Visible = dt.Rows.Count == 0;
                            return; // Success exit
                        }
                    }
                }
            }
            catch (SqlException)
            {
                ShowFallbackDbPanel();
                LoadFallbackGames(searchTerm, isCategory);
            }
        }

        private void ShowFallbackDbPanel()
        {
            pnlDbStatus.Visible = true;
            litDbStatusMessage.Text = "<strong>Notice:</strong> Connection to our central catalog database is temporarily unavailable. We have automatically switched to <strong>Local Database Fallback</strong> so you can continue browsing.";
        }

        private void LoadFallbackGames(string searchTerm, bool isCategory = false)
        {
            var allGames = GameDataStore.GetAllGames();
            
            // Purchase Hiding Logic: If user is logged in, filter out owned games
            if (Session["UserId"] != null)
            {
                string currentUserId = Session["UserId"].ToString();
                var library = Session["UserLibrary"] as List<LibraryItem> ?? new List<LibraryItem>();
                var ownedIds = library.Where(l => l.UserId == currentUserId).Select(l => l.GameId).ToList();
                allGames = allGames.Where(g => !ownedIds.Contains(g.Id)).ToList();
            }

            var filteredGames = allGames.AsQueryable();

            // 1. Search Filter
            if (!string.IsNullOrEmpty(searchTerm))
            {
                string cleanSearch = searchTerm.Trim('%');
                if (isCategory)
                    filteredGames = filteredGames.Where(g => g.Genre.IndexOf(cleanSearch, StringComparison.OrdinalIgnoreCase) >= 0);
                else
                    filteredGames = filteredGames.Where(g => g.Title.IndexOf(cleanSearch, StringComparison.OrdinalIgnoreCase) >= 0);
            }

            // 2. Sorting logic
            var ddl = (System.Web.UI.WebControls.DropDownList)Master.FindControl("ddlSortBy");
            string sortVal = ddl != null ? ddl.SelectedValue : "Popular";
            
            if (sortVal == "PriceAsc")
                filteredGames = filteredGames.OrderBy(g => g.Price);
            else if (sortVal == "PriceDesc")
                filteredGames = filteredGames.OrderByDescending(g => g.Price);
            else if (sortVal == "Newest")
                filteredGames = filteredGames.OrderByDescending(g => g.Id);
            else if (sortVal == "TopRated")
                filteredGames = filteredGames.OrderByDescending(g => g.Rating);
            else
                filteredGames = filteredGames.OrderBy(g => g.Id);

            // Execute & Bind
            var finalList = filteredGames.ToList();
            rptStoreGames.DataSource = finalList;
            rptStoreGames.DataBind();
            
            lblNoResults.Visible = finalList.Count == 0;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadGames(txtSearch.Text.Trim());
        }

        protected void rptStoreGames_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int gameId = Convert.ToInt32(e.CommandArgument);
            
            if (e.CommandName == "AddToCart")
            {
                var cartItems = Session["UserCart"] as List<CartItem> ?? new List<CartItem>();
                var game = GameDataStore.GetGameById(gameId);
                if(game != null) {
                    cartItems.Add(new CartItem { CartId = Guid.NewGuid().ToString(), GameId = game.Id, GameTitle = game.Title, Price = game.Price });
                    Session["UserCart"] = cartItems;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", string.Format("showNotification('Successfully added {0} to your Cart!');", game.Title.Replace("'", "\\'")), true);
                }
            }
            else if (e.CommandName == "AddToWishlist")
            {
                var wishlistItems = Session["UserWishlist"] as List<WishlistItem> ?? new List<WishlistItem>();
                var game = GameDataStore.GetGameById(gameId);
                if(game != null) {
                    wishlistItems.Add(new WishlistItem { WishlistId = Guid.NewGuid().ToString(), GameId = game.Id, GameTitle = game.Title, Price = game.Price, AddedDate = DateTime.Now });
                    Session["UserWishlist"] = wishlistItems;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", string.Format("showNotification('{0} has been added to your Wishlist ♥');", game.Title.Replace("'", "\\'")), true);
                }
            }
        }
    }
}
