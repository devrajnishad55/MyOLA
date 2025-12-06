using System;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI.WebControls;

namespace OLA
{
    public partial class Orders : System.Web.UI.Page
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
                if (Request.QueryString["userid"] != null)
                {
                    int id = Convert.ToInt32(Request.QueryString["userid"]);
                    LoadUserCourierData(id);
                }
            }
        }

        private void LoadUserCourierData(int userId)
        {
            string cs = "Data Source=.;Initial Catalog=OlaDB;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "SELECT Pickup, DropLocation, Details FROM CourierOrders WHERE UserID=@uid", con);

                cmd.Parameters.AddWithValue("@uid", userId);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtPickup.Text = dr["Pickup"].ToString();
                    txtDrop.Text = dr["DropLocation"].ToString();
                    txtDetails.Text = dr["Details"].ToString();
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string pickup = txtPickup.Text.Trim();
            string drop = txtDrop.Text.Trim();

            var dummyData = new[]
            {
        new { Price = "₹ 85", Distance = "6 km", ETA = "12 mins" },
        new { Price = "₹ 120", Distance = "12 km", ETA = "25 mins" },
        new { Price = "₹ 150", Distance = "15 km", ETA = "30 mins" },
        new { Price = "₹ 200", Distance = "20 km", ETA = "40 mins" },
        new { Price = "₹ 250", Distance = "25 km", ETA = "50 mins" }
    };

            Random rnd = new Random();
            int index = rnd.Next(dummyData.Length);

            var selected = dummyData[index];

            lblPrice.Text = selected.Price;
            lblDistance.Text = selected.Distance;
            lblETA.Text = selected.ETA;
        }

    }
}
