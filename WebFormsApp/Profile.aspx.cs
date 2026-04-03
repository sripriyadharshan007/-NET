using System;
using System.Web.UI;

namespace WebFormsApp
{
    public partial class Profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                lblAccountName.InnerText = Session["UserId"].ToString();
            }
        }
    }
}
