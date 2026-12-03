using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace BloodBankFinder
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["BloodConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["DonorID"] == null)
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                LoadDonorProfile();
                LoadEmergencyRequests();
            }
        }

        private void LoadDonorProfile()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_GetDonorByID", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@DonorID", Session["DonorID"]);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblName.Text = dr["FullName"].ToString();
                    txtEditName.Text = dr["FullName"].ToString();
                    ddlEditBG.SelectedValue = dr["BloodGroup"].ToString();
                    ddlEditCity.SelectedValue = dr["City"].ToString();
                    txtEditPhone.Text = dr["Phone"].ToString();
                    ddlEditStatus.SelectedValue = dr["IsAvailable"].ToString();
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_UpdateDonor", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@DonorID", Session["DonorID"]);
                cmd.Parameters.AddWithValue("@FullName", txtEditName.Text.Trim());
                cmd.Parameters.AddWithValue("@BloodGroup", ddlEditBG.SelectedValue);
                cmd.Parameters.AddWithValue("@City", ddlEditCity.SelectedValue);
                cmd.Parameters.AddWithValue("@Phone", txtEditPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@IsAvailable", ddlEditStatus.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();

                lblName.Text = txtEditName.Text.Trim();
                lblDashTitle.Text = "Profile Updated!";
                lblDashMsg.Text = "Your donor details and availability status have been saved.";
                pnlDashPopup.Visible = true;
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_DeleteDonor", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@DonorID", Session["DonorID"]);

                con.Open();
                cmd.ExecuteNonQuery();

                Session.Clear();
                Response.Redirect("Default.aspx");
            }
        }

        private void LoadEmergencyRequests()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_GetAllEmergencyRequests", con);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvRequests.DataSource = dt;
                gvRequests.DataBind();
            }
        }

        protected void gvRequests_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int requestId = Convert.ToInt32(gvRequests.DataKeys[e.RowIndex].Value);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_DeleteEmergencyRequest", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@RequestID", requestId);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadEmergencyRequests();
            lblDashTitle.Text = "Request Closed!";
            lblDashMsg.Text = "The emergency blood request has been marked as fulfilled and removed.";
            pnlDashPopup.Visible = true;
        }

        protected void btnDashOk_Click(object sender, EventArgs e)
        {
            pnlDashPopup.Visible = false;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}