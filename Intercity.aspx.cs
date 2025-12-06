using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OLA
{
    public partial class Intercity : Page
    {
        private string ConnString => ConfigurationManager.ConnectionStrings["OLASSConnectionString4"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Main.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadRides();
            }
        }

        private bool IsRideCancelledByUser(int rideId)
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(ConnString))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "SELECT Status FROM UserRideStatus WHERE UserID=@u AND RideID=@r",
                    con);

                cmd.Parameters.AddWithValue("@u", userId);
                cmd.Parameters.AddWithValue("@r", rideId);

                object result = cmd.ExecuteScalar();

                return result != null && result.ToString() == "Cancelled";
            }
        }

        private void LoadRides(string pickup = null, string destination = null)
        {
            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(ConnString))
            {
                con.Open();

                string sql = @"SELECT RideID, Place, ImageUrl, DistanceKm, BaseFare,
                               SeatsAvailable, DepartureDate
                               FROM Rides WHERE IsActive=1";

                if (!string.IsNullOrEmpty(destination))
                    sql += " AND Place LIKE @q";

                sql += " ORDER BY DepartureDate ASC";

                SqlCommand cmd = new SqlCommand(sql, con);

                if (!string.IsNullOrEmpty(destination))
                    cmd.Parameters.AddWithValue("@q", "%" + destination + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }

            rptRides.DataSource = dt;
            rptRides.DataBind();
        }

        protected void BtnBook_Click(object sender, EventArgs e)
        {
            LoadRides(txtPickup.Text.Trim(), txtDestination.Text.Trim());
        }

        protected void BtnRefresh_Click(object sender, EventArgs e)
        {
            txtPickup.Text = "";
            txtDestination.Text = "";
            LoadRides();
        }

        protected void BtnCancel_Click(object sender, EventArgs e)
        {
            int rideId = int.Parse(((Button)sender).CommandArgument);
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(ConnString))
            {
                con.Open();

                SqlCommand check = new SqlCommand(
                    "SELECT COUNT(*) FROM UserRideStatus WHERE UserID=@u AND RideID=@r", con);

                check.Parameters.AddWithValue("@u", userId);
                check.Parameters.AddWithValue("@r", rideId);

                int exists = Convert.ToInt32(check.ExecuteScalar());

                if (exists == 0)
                {
                    SqlCommand insert = new SqlCommand(
                        "INSERT INTO UserRideStatus (UserID, RideID, Status) VALUES (@u, @r, 'Cancelled')", con);

                    insert.Parameters.AddWithValue("@u", userId);
                    insert.Parameters.AddWithValue("@r", rideId);

                    insert.ExecuteNonQuery();
                }
                else
                {
                    SqlCommand update = new SqlCommand(
                        "UPDATE UserRideStatus SET Status='Cancelled' WHERE UserID=@u AND RideID=@r", con);

                    update.Parameters.AddWithValue("@u", userId);
                    update.Parameters.AddWithValue("@r", rideId);

                    update.ExecuteNonQuery();
                }
            }

            LoadRides();
        }

        protected void BtnConfirmServer_Click(object sender, EventArgs e)
        {
            int rideId = int.Parse(hfSelectedRideId.Value);

            using (SqlConnection con = new SqlConnection(ConnString))
            {
                con.Open();

                using (SqlTransaction tx = con.BeginTransaction())
                {
                    SqlCommand check = new SqlCommand(
                        "SELECT SeatsAvailable FROM Rides WHERE RideID=@id", con, tx);

                    check.Parameters.AddWithValue("@id", rideId);

                    object o = check.ExecuteScalar();

                    int seats = Convert.ToInt32(o);

                    if (seats <= 0)
                    {
                        tx.Rollback();
                        return;
                    }

                    SqlCommand update = new SqlCommand(
                        "UPDATE Rides SET SeatsAvailable = SeatsAvailable - 1 WHERE RideID=@id",
                        con, tx);

                    update.Parameters.AddWithValue("@id", rideId);  // FIXED
                    update.ExecuteNonQuery();

                    SqlCommand insert = new SqlCommand("INSERT INTO Bookings (RideId, Pickup, Destination, BookedAt) VALUES(@id, @p, @d, GETDATE())", con, tx);

                    insert.Parameters.AddWithValue("@id", rideId);
                    insert.Parameters.AddWithValue("@p", txtPickup.Text.Trim());
                    insert.Parameters.AddWithValue("@d", txtDestination.Text.Trim());

                    insert.ExecuteNonQuery();

                    tx.Commit();
                }
            }

            LoadRides();
        }

        protected void rptRides_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                int rideId = Convert.ToInt32(DataBinder.Eval(e.Item.DataItem, "RideID"));

                Button btnCancel = (Button)e.Item.FindControl("btnCancel");
                Literal lit = (Literal)e.Item.FindControl("litBookStatus");

                if (IsRideCancelledByUser(rideId))
                {
                    lit.Text = "<span class='text-danger fw-bold'>Cancelled</span>";
                    btnCancel.Enabled = false;
                }
            }
        }
    }
}
