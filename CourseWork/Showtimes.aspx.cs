using System;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class Showtimes : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["ConnectionString3"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                using (OracleConnection con = new OracleConnection(conStr))
                {
                    string query = "INSERT INTO BOOKING_SHOW (SHOW_ID, SHOW_DATE, SHOW_TIME, BASE_PRICE, IS_HOLIDAY, BOOKING_ID) " +
                                   "VALUES (:SHOW_ID, :SHOW_DATE, :SHOW_TIME, :BASE_PRICE, :IS_HOLIDAY, :BOOKING_ID)";

                    using (OracleCommand cmd = new OracleCommand(query, con))
                    {
                        cmd.Parameters.Add(":SHOW_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtShowId.Text);
                        cmd.Parameters.Add(":SHOW_DATE", OracleDbType.Date).Value = Convert.ToDateTime(txtShowDate.Text);
                        cmd.Parameters.Add(":SHOW_TIME", OracleDbType.Varchar2).Value = txtShowTime.Text;
                        cmd.Parameters.Add(":BASE_PRICE", OracleDbType.Decimal).Value = Convert.ToDecimal(txtBasePrice.Text);
                        cmd.Parameters.Add(":IS_HOLIDAY", OracleDbType.Decimal).Value = Convert.ToDecimal(txtIsHoliday.Text);
                        cmd.Parameters.Add(":BOOKING_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtBookingId.Text);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Showtime inserted successfully.";
                ClearFields();
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = ex.Message;
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearFields();
            lblMessage.Text = "";
        }

        private void ClearFields()
        {
            txtShowId.Text = "";
            txtShowDate.Text = "";
            txtShowTime.Text = "";
            txtBasePrice.Text = "";
            txtIsHoliday.Text = "";
            txtBookingId.Text = "";
        }
    }
}