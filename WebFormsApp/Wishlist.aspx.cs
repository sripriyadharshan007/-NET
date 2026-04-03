using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormsApp
{
    [Serializable]
    public class WishlistItem
    {
        public string WishlistId { get; set; }
        public int GameId { get; set; }
        public string GameTitle { get; set; }
        public decimal Price { get; set; }
        public DateTime AddedDate { get; set; }
    }

    public partial class Wishlist : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserId"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                lblUsername.InnerText = Session["UserId"].ToString();

                InitializeMockData();
                BindWishlist();
            }
        }

        private void InitializeMockData()
        {
            if (Session["UserWishlist"] == null)
            {
                Session["UserWishlist"] = new List<WishlistItem>();
            }
        }

        private void BindWishlist()
        {
            var items = Session["UserWishlist"] as List<WishlistItem>;
            
            if (items != null && items.Count > 0)
            {
                // Has games
                rptWishlist.DataSource = items;
                rptWishlist.DataBind();
                
                rptWishlist.Visible = true;
                pnlEmptyWishlist.Visible = false;
            }
            else
            {
                // Empty state
                rptWishlist.Visible = false;
                pnlEmptyWishlist.Visible = true;
            }
        }

        protected void rptWishlist_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string wishlistId = e.CommandArgument.ToString();
            var items = Session["UserWishlist"] as List<WishlistItem>;
            
            if (items == null) return;

            var targetItem = items.FirstOrDefault(i => i.WishlistId == wishlistId);
            if (targetItem == null) return;

            if (e.CommandName == "MoveToCart")
            {
                // Simulate adding to an actual cart, then removing from wishlist
                items.Remove(targetItem);
                Session["UserWishlist"] = items;

                ShowMessage(string.Format("Successfully moved <strong>{0}</strong> to your Cart!", targetItem.GameTitle));
                BindWishlist();
            }
            else if (e.CommandName == "Remove")
            {
                // Simply remove from wishlist
                items.Remove(targetItem);
                Session["UserWishlist"] = items;

                ShowMessage(string.Format("Removed <strong>{0}</strong> from your Wishlist.", targetItem.GameTitle));
                BindWishlist();
            }
        }

        private void ShowMessage(string htmlMessage)
        {
            pnlMessage.Visible = true;
            litMessage.Text = htmlMessage;
        }

        protected void btnCloseMsg_Click(object sender, EventArgs e)
        {
            pnlMessage.Visible = false;
        }
    }
}
