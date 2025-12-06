using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace OLA
{
    public partial class ViewRides : System.Web.UI.Page
    {
        private readonly string connStr = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=OLASS;Integrated Security=True;Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Main.aspx");
                    return;
                }

                LoadRides();
            }
        }

        private void LoadRides()
        {
            int userId;
            if (!int.TryParse(Session["UserID"]?.ToString(), out userId))
            {
                lblMessage.Text = "Session invalid. Please login again.";
                return;
            }

            DataTable dt = new DataTable();
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT ID, Pick, Dropp, Carss, Distancess, Fairs, Statuss FROM OL1 WHERE UserID = @UID ORDER BY ID DESC", conn))
            {
                cmd.Parameters.AddWithValue("@UID", userId);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }

            GridView1.DataSource = dt;
            GridView1.DataBind();
        }

        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelRide")
            {
                int rideId;
                if (!int.TryParse(e.CommandArgument.ToString(), out rideId))
                {
                    lblMessage.Text = "Invalid ride id.";
                    return;
                }

                int userId = Convert.ToInt32(Session["UserID"]);

                using (SqlConnection conn = new SqlConnection(connStr))
                using (SqlCommand cmd = new SqlCommand("UPDATE OL1 SET Statuss = 'Cancelled' WHERE ID = @ID AND UserID = @UID AND Statuss != 'Cancelled'", conn))
                {
                    cmd.Parameters.AddWithValue("@ID", rideId);
                    cmd.Parameters.AddWithValue("@UID", userId);

                    conn.Open();
                    int affected = cmd.ExecuteNonQuery();
                    conn.Close();

                    if (affected > 0)
                    {
                        lblMessage.Text = "✅ Ride cancelled successfully!";
                    }
                    else
                    {
                        lblMessage.Text = "Cannot cancel ride (maybe already cancelled or not yours).";
                    }
                }

                LoadRides();
            }
        }
    }
}
