using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OLA
{
    public partial class Auto : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=OLASS;Integrated Security=True;Encrypt=False");
            if (Session["UserID"] == null)
            {
                Response.Redirect("Main.aspx");
                return;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Main.aspx");
                return;
            }
            int userId = Convert.ToInt32(Session["UserID"]);

            string pickup = TextBox1.Text.Trim();
            string drop = TextBox2.Text.Trim();
            string auto = ddlCarType.SelectedValue;
            double distance = Convert.ToDouble(TextBox3.Text);

            double rate = 0;
            switch (auto)
            {
                case "Cycle Rickshaws": rate = 10; break;
                case "Auto Rickshaws": rate = 20; break;
                case "Electric Rickshaws": rate = 30; break;
                default:
                    lblFare.Text = "⚠️ Please select a Auto type!";
                    return;
            }

            double fare = rate * distance;
            lblFare.Text = $"Estimated Fare: ₹{fare}";

            string query = @"Insert into OL1 (Pick, Dropp, Carss, Distancess, Fairs, Statuss, UserID) values (@Pick, @Dropp, @Carss, @Distancess, @Fairs, @Statuss, @UserID)";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Pick", pickup);
                cmd.Parameters.AddWithValue("@Dropp", drop);
                cmd.Parameters.AddWithValue("@Carss", auto);
                cmd.Parameters.AddWithValue("@Distancess", distance);
                cmd.Parameters.AddWithValue("@Fairs", fare);
                cmd.Parameters.AddWithValue("@Statuss", "Booked");
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            Session["Pick"] = pickup;
            Session["Drop"] = drop;
            Session["Car"] = auto;
            Session["Distance"] = distance;
            Session["Fare"] = fare;

            Response.Redirect("Confirms.aspx");
        }
    }
}