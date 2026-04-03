using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormsApp
{
    public partial class Checkout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindOrderSummary();
            }
        }

        private void BindOrderSummary()
        {
            var cartItems = Session["UserCart"] as List<CartItem>;
            
            if (cartItems == null || cartItems.Count == 0)
            {
                // Cannot checkout an empty cart, return user to store
                Response.Redirect("Store.aspx");
                return;
            }

            // Bind shopping items to the summary panel
            rptSummary.DataSource = cartItems;
            rptSummary.DataBind();

            // Perform calculations
            decimal subtotal = cartItems.Sum(i => i.Price);
            decimal tax = subtotal * 0.08m; // 8% flat simulated tax
            decimal total = subtotal + tax;

            lblSubtotal.InnerHtml = string.Format("&#8377; {0:F2}", subtotal);
            lblTax.InnerHtml = string.Format("&#8377; {0:F2}", tax);
            lblTotal.InnerHtml = string.Format("&#8377; {0:F2}", total);
            
            // Retain total transaction memory for invoice receipt
            Session["CheckoutTotal"] = total;
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            // Simulate Payment Validation
            if (string.IsNullOrWhiteSpace(txtName.Text) || string.IsNullOrWhiteSpace(txtCard.Text))
            {
                lblError.Text = "Please fill in your Name and Card Number to proceed.";
                lblError.Visible = true;
                return;
            }

            var cartItems = Session["UserCart"] as List<CartItem>;
            if (cartItems == null || cartItems.Count == 0)
            {
                Response.Redirect("Store.aspx");
                return;
            }

            // Get logged in profile
            string userId = Session["UserId"] != null ? Session["UserId"].ToString() : "GamerOne";

            // Process Migration: Move Games from Cart -> user's Library
            var libraryItems = Session["UserLibrary"] as List<LibraryItem> ?? new List<LibraryItem>();
            
            foreach (var cartItem in cartItems)
            {
                // Avoid duplicating owned games (optional security layer)
                if (!libraryItems.Any(l => l.UserId == userId && l.GameId == cartItem.GameId))
                {
                    libraryItems.Add(new LibraryItem 
                    { 
                        LibraryId = Guid.NewGuid().ToString(),
                        UserId = userId,
                        GameId = cartItem.GameId,
                        GameTitle = cartItem.GameTitle,
                        PurchaseDate = DateTime.Now
                    });
                }
            }
            
            Session["UserLibrary"] = libraryItems; // Confirm save into Library state

            // Map and Generate Digital Invoice values
            lblOrderId.InnerText = "TXN-" + new Random().Next(10000, 99999);
            lblOrderDate.InnerText = DateTime.Now.ToString("MMMM dd, yyyy");
            lblOrderName.InnerText = txtName.Text.Trim(); // Shows who was billed
            
            decimal totalPaid = Session["CheckoutTotal"] != null ? Convert.ToDecimal(Session["CheckoutTotal"]) : 0;
            lblOrderTotal.InnerHtml = string.Format("&#8377; {0:F2}", totalPaid);
            lblOrderItems.InnerText = cartItems.Count.ToString();

            // Clear the Cart completely now that process finished
            Session["UserCart"] = new List<CartItem>();

            // View Transition (Show invoice, hide checkout)
            pnlCheckout.Visible = false;
            pnlInvoice.Visible = true;
        }
    }
}
