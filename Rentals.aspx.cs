using System;
using System.Data;
using System.Data.SqlClient;

namespace OLA
{
    public partial class Rentals : System.Web.UI.Page
    {
        private readonly string connStr = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=OLASS;Integrated Security=True;Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Main.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadCurrentRide();
            }
        }

        private void LoadCurrentRide()
        {
            if (Session["UserID"] == null)
            {
                lblRideInfo.Text = "Please login to see your rental.";
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT TOP 1 Carss, Hours, Fairs, Statuss FROM Rentals WHERE UserID = @UID ORDER BY ID DESC",
                    conn))
                {
                    cmd.Parameters.AddWithValue("@UID", userId);

                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        // Yaha jo dikhega — woh kabhi gayab nahi hoga
                        lblRideInfo.Text =
                            "Car: " + dr["Carss"].ToString() + "<br/>" +
                            "Hours: " + dr["Hours"].ToString() + "<br/>" +
                            "Fare: ₹" + dr["Fairs"].ToString() + "<br/>" +
                            "Status: " + dr["Statuss"].ToString();
                    }
                    else
                    {
                        lblRideInfo.Text = "No active rental.";
                    }

                    conn.Close();
                }
            }
        }





        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtHours.Text))
            {
                lblFare.Text = "Enter hours!";
                return;
            }

            int hours = int.Parse(txtHours.Text);
            decimal rate = 0;

            switch (ddlCar.SelectedValue)
            {
                case "Suzuki":
                    rate = 150;
                    break;
                case "Baleno":
                    rate = 200;
                    break;
                case "Innova":
                    rate = 350;
                    break;
                case "Fortuner":
                    rate = 450;
                    break;
                default:
                    rate = 0;
                    break;
            }

            lblFare.Text = (rate * hours).ToString();
        }



        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            string car = ddlCar.SelectedValue;
            int hours = Convert.ToInt32(txtHours.Text);
            decimal fare = Convert.ToDecimal(lblFare.Text.Replace("₹", ""));

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Rentals (UserID, Carss, Hours, Fairs, Statuss) VALUES (@UID, @C, @H, @F, 'Confirmed')", conn))
                {
                    cmd.Parameters.AddWithValue("@UID", userId);
                    cmd.Parameters.AddWithValue("@C", car);
                    cmd.Parameters.AddWithValue("@H", hours);
                    cmd.Parameters.AddWithValue("@F", fare);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }

            LoadCurrentRide();
        }



        protected void btnCancel_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand cmd = new SqlCommand(
                    "UPDATE Rentals SET Statuss='Cancelled' WHERE UserID=@UID AND Statuss='Confirmed'", conn))
                {
                    cmd.Parameters.AddWithValue("@UID", userId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }

            LoadCurrentRide();
        }

    }
}
