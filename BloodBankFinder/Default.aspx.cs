using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace BloodBankFinder
{
    public partial class Default : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["BloodConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadAllAvailableDonors();
        }

        private void LoadAllAvailableDonors()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_GetAllAvailableDonors", con);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvDonors.DataSource = dt;
                gvDonors.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_SearchDonors", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@BloodGroup", ddlBloodGroup.SelectedValue);
                cmd.Parameters.AddWithValue("@City", ddlCity.SelectedValue);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvDonors.DataSource = dt;
                gvDonors.DataBind();
            }
        }

        protected void btnPostRequest_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("sp_InsertEmergencyRequest", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@PatientName", txtPatient.Text.Trim());
                cmd.Parameters.AddWithValue("@BloodGroup", ddlReqBlood.SelectedValue);
                cmd.Parameters.AddWithValue("@HospitalName", txtHospital.Text.Trim());
                cmd.Parameters.AddWithValue("@City", ddlReqCity.SelectedValue);
                cmd.Parameters.AddWithValue("@ContactPhone", txtContact.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();

                txtPatient.Text = "";
                txtHospital.Text = "";
                txtContact.Text = "";
                pnlAlertModal.Visible = true;
            }
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlAlertModal.Visible = false;
        }
    }
}