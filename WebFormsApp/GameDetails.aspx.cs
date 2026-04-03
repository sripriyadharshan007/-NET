using System;
using System.Collections.Generic;
using System.Web.UI;

namespace WebFormsApp
{
    public partial class GameDetails : Page
    {
        private int CurrentGameId 
        {
            get 
            {
                int id = 0;
                int.TryParse(Request.QueryString["id"], out id);
                return id;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (CurrentGameId > 0)
                {
                    LoadGameDetails();
                }
                else
                {
                    lblError.Text = "Invalid Game ID.";
                    lblError.Visible = true;
                }
            }
        }

        private void LoadGameDetails()
        {
            var game = GameDataStore.GetGameById(CurrentGameId);
            if (game != null)
            {
                pnlGameDetails.Visible = true;
                litTitle.Text = game.Title;
                litRating.Text = game.Rating.ToString("0.0");
                litGenre.Text = game.Genre;
                litDesc.Text = game.Description;
                litPrice.Text = game.Price.ToString("0.00");
                
                string imageUrl = GameImageHelper.GetImageUrl(game.Title, game.ImageUrl);
                imgGame.ImageUrl = imageUrl;

                if (Session["Username"] != null)
                {
                    pnlReviewForm.Visible = true;
                    pnlLoginPrompt.Visible = false;
                }
                else
                {
                    pnlReviewForm.Visible = false;
                    pnlLoginPrompt.Visible = true;
                }

                BindReviews();
            }
            else
            {
                lblError.Text = "Game not found.";
                lblError.Visible = true;
            }
        }

        private void BindReviews()
        {
            var reviews = GameDataStore.GetReviewsForGame(CurrentGameId);
            rptReviews.DataSource = reviews;
            rptReviews.DataBind();
            
            lblNoReviews.Visible = reviews.Count == 0;
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            var game = GameDataStore.GetGameById(CurrentGameId);
            if(game != null) {
                var cartItems = Session["UserCart"] as List<CartItem> ?? new List<CartItem>();
                cartItems.Add(new CartItem { CartId = Guid.NewGuid().ToString(), GameId = game.Id, GameTitle = game.Title, Price = game.Price });
                Session["UserCart"] = cartItems;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", string.Format("showNotification('Successfully added {0} to your Cart!');", game.Title.Replace("'", "\\'")), true);
            }
        }

        protected void btnAddToWishlist_Click(object sender, EventArgs e)
        {
            var game = GameDataStore.GetGameById(CurrentGameId);
            if(game != null) {
                var wishlistItems = Session["UserWishlist"] as List<WishlistItem> ?? new List<WishlistItem>();
                wishlistItems.Add(new WishlistItem { WishlistId = Guid.NewGuid().ToString(), GameId = game.Id, GameTitle = game.Title, Price = game.Price, AddedDate = DateTime.Now });
                Session["UserWishlist"] = wishlistItems;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", string.Format("showNotification('{0} has been added to your Wishlist ♥');", game.Title.Replace("'", "\\'")), true);
            }
        }

        protected void btnSubmitReview_Click(object sender, EventArgs e)
        {
            if (Session["Username"] == null) return;
            
            string username = Session["Username"].ToString();
            string comment = txtComment.Text.Trim();
            int rating = 5;
            int.TryParse(ddlRating.SelectedValue, out rating);

            if (!string.IsNullOrEmpty(comment))
            {
                GameDataStore.AddReview(CurrentGameId, username, rating, comment);
                txtComment.Text = "";
                BindReviews();
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "showNotification('Review submitted successfully!');", true);
            }
        }

        protected string GetStars(object ratingObj)
        {
            int rating = Convert.ToInt32(ratingObj);
            return new String('★', rating) + new String('☆', 5 - rating);
        }
    }
}
