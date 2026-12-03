using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace BloodBankFinder
{
    public partial class Register : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["BloodConn"].ConnectionString;

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("sp_InsertDonor", con);
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@FullName", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@BloodGroup", ddlBG.SelectedValue);
                    cmd.Parameters.AddWithValue("@City", ddlCity.SelectedValue);
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();

                    // Show Custom Styled Modal Pop-up
                    lblPopupTitle.Text = "Registration Successful!";
                    lblPopupMsg.Text = "Welcome, " + txtName.Text.Trim() + "! Your donor profile is now active.";
                    pnlPopup.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblPopupTitle.Text = "Registration Failed";
                lblPopupMsg.Text = ex.Message;
                btnPopupOk.Text = "Close";
                pnlPopup.Visible = true;
            }
        }

        protected void btnPopupOk_Click(object sender, EventArgs e)
        {
            if (btnPopupOk.Text == "Proceed to Login")
                Response.Redirect("Login.aspx");
            else
                pnlPopup.Visible = false;
        }
    }
}