using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;

namespace BloodBankFinder
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["BloodConn"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT DonorID, FullName FROM Donors WHERE Email=@Email AND Password=@Pass";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Pass", txtPassword.Text.Trim());

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    Session["DonorID"] = dr["DonorID"].ToString();
                    Session["DonorName"] = dr["FullName"].ToString();
                    Response.Redirect("Dashboard.aspx");
                }
                else
                {
                    lblError.Text = "Invalid Email or Password!";
                }
            }
        }

        
        protected void lnkForgot_Click(object sender, EventArgs e)
        {
            lblResetMsg.Text = "";
            pnlForgotModal.Visible = true;
        }

        
        protected void btnResetPass_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_ResetPassword", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Email", txtResetEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Phone", txtResetPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@NewPassword", txtNewPass.Text.Trim());

                con.Open();
                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    lblResetMsg.ForeColor = Color.Green;
                    lblResetMsg.Text = "Password updated successfully! Click Cancel to login.";
                }
                else
                {
                    lblResetMsg.ForeColor = Color.Red;
                    lblResetMsg.Text = "Email and Mobile Number do not match our records.";
                }
            }
        }

        protected void btnCloseForgot_Click(object sender, EventArgs e)
        {
            pnlForgotModal.Visible = false;
        }
    }
}