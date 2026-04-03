using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormsApp
{
    [Serializable]
    public class CartItem
    {
        public string CartId { get; set; }
        public int GameId { get; set; }
        public string GameTitle { get; set; }
        public decimal Price { get; set; }
    }

    public partial class Cart : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InitializeMockCart();
                BindCart();
            }
        }

        private void InitializeMockCart()
        {
            if (Session["UserCart"] == null)
            {
                Session["UserCart"] = new List<CartItem>();
            }
        }

        private void BindCart()
        {
            var cartItems = Session["UserCart"] as List<CartItem>;
            
            if (cartItems != null && cartItems.Count > 0)
            {
                pnlCartContent.Visible = true;
                pnlEmptyCart.Visible = false;
                
                rptCart.DataSource = cartItems;
                rptCart.DataBind();
                
                CalculateTotals(cartItems);
            }
            else
            {
                pnlCartContent.Visible = false;
                pnlEmptyCart.Visible = true;
            }
        }

        private void CalculateTotals(List<CartItem> items)
        {
            int count = items.Count;
            decimal subtotal = items.Sum(i => i.Price);
            decimal tax = subtotal * 0.08m; // 8% pseudo tax
            decimal total = subtotal + tax;

            lblItemCount.InnerText = count.ToString();
            lblSubtotal.InnerHtml = string.Format("&#8377; {0:F2}", subtotal);
            lblTax.InnerHtml = string.Format("&#8377; {0:F2}", tax);
            lblTotal.InnerHtml = string.Format("&#8377; {0:F2}", total);
        }

        protected void rptCart_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                string cartId = e.CommandArgument.ToString();
                var cartItems = Session["UserCart"] as List<CartItem>;
                
                if (cartItems != null)
                {
                    var itemToRemove = cartItems.FirstOrDefault(i => i.CartId == cartId);
                    if (itemToRemove != null)
                    {
                        cartItems.Remove(itemToRemove);
                        Session["UserCart"] = cartItems;
                        
                        pnlMessage.Visible = true;
                        litMessage.Text = string.Format("<strong>{0}</strong> was removed from your cart.", itemToRemove.GameTitle);
                        
                        BindCart();
                    }
                }
            }
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Checkout.aspx");
        }

        protected void btnCloseMsg_Click(object sender, EventArgs e)
        {
            pnlMessage.Visible = false;
        }
    }
}
