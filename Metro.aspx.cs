using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace OLA
{
    public partial class Metro : System.Web.UI.Page
    {
        private readonly string connStr = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=OLASS;Integrated Security=True;Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Main.aspx");
                return;
            }
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Main.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            string city = DropDownList1.SelectedValue;
            string from = Textbox1.Text.Trim();
            string to = Textbox2.Text.Trim();
            string date = Dates.Text;
            string time = Times.Text;

            int passengers = 1;
            int.TryParse(Request.Form[hfPassengers.UniqueID], out passengers);

            DateTime rideDate;
            if (!DateTime.TryParse(date, out rideDate))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "err", "alert('Invalid date format.');", true);
                return;
            }

            if (rideDate.Date < DateTime.Now.Date)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "err", "alert('You cannot book for a past date.');", true);
                return;
            }
            // ---------------------------------------

            int baseRate = city == "Delhi" ? 12 : (city == "Bengaluru" ? 11 : 10);
            int pseudoDist = Math.Max(1, ((from.Length + to.Length) / 6));
            decimal fare = baseRate * pseudoDist * Math.Max(1, passengers);

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand(@"INSERT INTO OL1 
            (Pick, Dropp, Carss, Distancess, Fairs, Statuss, UserID)
            VALUES (@Pick, @Dropp, @Carss, @Distancess, @Fairs, @Statuss, @UserID)", conn))
                {
                    cmd.Parameters.AddWithValue("@Pick", from);
                    cmd.Parameters.AddWithValue("@Dropp", to);
                    cmd.Parameters.AddWithValue("@Carss", city);
                    cmd.Parameters.AddWithValue("@Distancess", pseudoDist);
                    cmd.Parameters.AddWithValue("@Fairs", fare);
                    cmd.Parameters.AddWithValue("@Statuss", "Booked");
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    conn.Open();
                    int rows = cmd.ExecuteNonQuery();
                    conn.Close();

                    if (rows > 0)
                    {
                        Session["LastPick"] = from;
                        Session["LastDrop"] = to;
                        Session["LastFare"] = fare;
                        Response.Redirect("ViewRides.aspx");
                    }
                    else
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "err", "alert('Booking failed. Try again.');", true);
                    }
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "err", $"alert('Error: {ex.Message}');", true);
            }
        }

    }
}
