using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace OLA
{
    public partial class Main : System.Web.UI.Page
    {
        SqlConnection conn = new SqlConnection("Data Source=(localdb)\\MSSQLLocalDB;Initial Catalog=OLASS;Integrated Security=True;Encrypt=False");

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string emailOrUser = TextBox1.Text.Trim();
            string pass = TextBox2.Text.Trim();

            string query = "Select ID, Username from OL where (Email = @User OR Username = @User) AND Password = @Pass";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@User", emailOrUser);
                cmd.Parameters.AddWithValue("@Pass", pass);

                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    Session["UserID"] = dr["ID"].ToString();
                    Session["UserName"] = dr["Username"].ToString();   // ⭐ Added line

                    conn.Close();
                    Response.Redirect("UBER.aspx");
                }
                else
                {
                    conn.Close();
                    Response.Write("<script>alert('❌ Invalid username or password');</script>");
                }
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            string username = TextBox3.Text.Trim();
            string email = TextBox4.Text.Trim();
            string pass = TextBox5.Text.Trim();
            string confpass = TextBox6.Text.Trim();

            if (pass != confpass)
            {
                Response.Write("<script>alert('⚠️ Password and Confirm Password must match');</script>");
                return;
            }

            string checkQuery = "Select COUNT(*) from OL where Email = @Email OR Username = @Username";
                using (SqlCommand C = new SqlCommand(checkQuery, conn))
                {
                    C.Parameters.AddWithValue("@Email", email);
                    C.Parameters.AddWithValue("@Username", username);

                    conn.Open();
                    int exists = (int)C.ExecuteScalar();
                    conn.Close();

                    if (exists > 0)
                    {
                        Response.Write("<script>alert('⚠️ Username or Email already exists');</script>");
                        return;
                    }
                }

                string insertQuery = "Insert into OL (Username, Email, Password, Conform_Password) values (@Username, @Email, @Pass, @ConfPass)";
                using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", pass);
                    cmd.Parameters.AddWithValue("@ConfPass", confpass);

                    conn.Open();
                    int row = cmd.ExecuteNonQuery();
                    conn.Close();

                    if (row > 0)
                    {
                        Response.Write("<script>alert('✅ Registered Successfully! Now you can login.');</script>");
                    }
                    else
                    {
                        Response.Write("<script>alert('❌ Registration Failed');</script>");
                    }
                }
        }
    }
}
