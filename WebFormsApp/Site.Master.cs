using System;
using System.Web.UI;

namespace WebFormsApp
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] != null)
            {
                lnkLogin.Text = "View Profile";
                lnkLogin.NavigateUrl = "~/Profile.aspx";
            }
        }

        protected void ddlSortBy_SelectedIndexChanged(object sender, EventArgs e)
        {
            var ddl = (System.Web.UI.WebControls.DropDownList)sender;
            string sort = ddl.SelectedValue;
            
            if (!Request.AppRelativeCurrentExecutionFilePath.Equals("~/Store.aspx", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Store.aspx?sort=" + sort);
            }
        }
    }
}
