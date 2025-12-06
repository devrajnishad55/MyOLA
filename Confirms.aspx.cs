using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OLA
{
    public partial class Confirms : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Main.aspx");
                return;
            }
            if (!IsPostBack)
            {
                Picks.Text = Session["Pick"]?.ToString();
                Drops.Text = Session["Drop"]?.ToString();
                Cars.Text = Session["Car"]?.ToString();
                Distances.Text = Session["Distance"]?.ToString();
                Fares.Text = Session["Fare"]?.ToString();
            }
        }

        protected void btnViewRides_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewRides.aspx");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("Ride.aspx");
        }
    }
}