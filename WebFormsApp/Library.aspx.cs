using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormsApp
{
    [Serializable]
    public class LibraryItem
    {
        public string LibraryId { get; set; }
        public string UserId { get; set; }
        public int GameId { get; set; }
        public string GameTitle { get; set; }
        public string ImageUrl { get; set; }
        public DateTime PurchaseDate { get; set; }
    }

    public partial class Library : Page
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
                    
                string currentUserId = Session["UserId"].ToString();
                lblUsername.InnerText = currentUserId;

                InitializeLibrarySession(currentUserId);
                BindLibrary(currentUserId);
            }
        }

        private void InitializeLibrarySession(string userId)
        {
            if (Session["UserLibrary"] == null)
            {
                Session["UserLibrary"] = new List<LibraryItem>();
            }
        }

        private void BindLibrary(string userId)
        {
            var libraryItems = Session["UserLibrary"] as List<LibraryItem>;
            
            if (libraryItems != null)
            {
                // Filter specifically for the logged in user
                var userGames = libraryItems.Where(i => i.UserId == userId).OrderByDescending(i => i.PurchaseDate).ToList();

                if (userGames.Count > 0)
                {
                    rptLibrary.DataSource = userGames;
                    rptLibrary.DataBind();
                    
                    rptLibrary.Visible = true;
                    pnlEmptyLibrary.Visible = false;
                }
                else
                {
                    rptLibrary.Visible = false;
                    pnlEmptyLibrary.Visible = true;
                }
            }
        }
    }
}
