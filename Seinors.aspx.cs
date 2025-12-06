using System;
using System.Data;
using System.Data.SqlClient;

namespace OLA
{
    public partial class Seinors : System.Web.UI.Page
    {
        string connStr = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=OLASS;Integrated Security=True;Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("Main.aspx");

            if (!IsPostBack)
                BindRides();
        }

        protected void btnBook_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            string name = txtName.Text.Trim();
            int age = int.Parse(txtAge.Text.Trim());
            string pickup = txtPickup.Text.Trim();
            string drop = txtDrop.Text.Trim();
            decimal km = decimal.Parse(txtKm.Text.Trim());
            DateTime date = DateTime.Parse(txtDate.Text);

            if (age < 50)
            {
                lblMessage.Text = "Ride Cancelled. Only users aged 50+ can book this ride.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            if (date.Date < DateTime.Now.Date)
            {
                lblMessage.Text = "You cannot book a ride for a past date.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }
            decimal baseFare = km * 12;
            decimal discountedFare = baseFare * 0.40m; 

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO SeniorRides (UserID, Name, Age, Pickup, DropLocation, Kilometers, RideDate, Fare, Status) " +
                    "VALUES (@UserID,@Name,@Age,@Pickup,@Drop,@Km,@Date,@Fare,'Booked')", con);

                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Age", age);
                cmd.Parameters.AddWithValue("@Pickup", pickup);
                cmd.Parameters.AddWithValue("@Drop", drop);
                cmd.Parameters.AddWithValue("@Km", km);
                cmd.Parameters.AddWithValue("@Date", date);
                cmd.Parameters.AddWithValue("@Fare", discountedFare);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMessage.Text = "Ride Booked Successfully!";
            lblMessage.ForeColor = System.Drawing.Color.LightGreen;

            BindRides();
        }

        private void BindRides()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter(
                    "SELECT RideID, Pickup, DropLocation, Kilometers, RideDate, Fare, Status FROM SeniorRides WHERE UserID=@UserID",
                    con);

                da.SelectCommand.Parameters.AddWithValue("@UserID", userId);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvRides.DataSource = dt;
                gvRides.DataBind();
            }
        }

        protected void gvRides_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelRide")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                int rideID = Convert.ToInt32(gvRides.DataKeys[rowIndex].Value);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE SeniorRides SET Status='Cancelled' WHERE RideID=@ID", con);
                    cmd.Parameters.AddWithValue("@ID", rideID);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                BindRides();
            }
        }
    }
}
