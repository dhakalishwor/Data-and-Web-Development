using System;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class Booking : System.Web.UI.Page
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
                    string query = "INSERT INTO BOOKING (BOOKING_ID, PURCHASE_TIME, BOOKING_DATE, BOOKING_STATUS, TOTAL_AMOUNT, USER_ID) " +
                                   "VALUES (:BOOKING_ID, :PURCHASE_TIME, :BOOKING_DATE, :BOOKING_STATUS, :TOTAL_AMOUNT, :USER_ID)";

                    using (OracleCommand cmd = new OracleCommand(query, con))
                    {
                        cmd.Parameters.Add(":BOOKING_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtBookingId.Text);

                        DateTime purchaseTime;
                        if (DateTime.TryParse(txtPurchaseTime.Text, out purchaseTime))
                            cmd.Parameters.Add(":PURCHASE_TIME", OracleDbType.TimeStamp).Value = purchaseTime;
                        else
                            cmd.Parameters.Add(":PURCHASE_TIME", OracleDbType.TimeStamp).Value = DateTime.Now;

                        cmd.Parameters.Add(":BOOKING_DATE", OracleDbType.Date).Value = Convert.ToDateTime(txtBookingDate.Text);
                        cmd.Parameters.Add(":BOOKING_STATUS", OracleDbType.Varchar2).Value = ddlBookingStatus.SelectedValue;
                        cmd.Parameters.Add(":TOTAL_AMOUNT", OracleDbType.Decimal).Value = Convert.ToDecimal(txtTotalAmount.Text);
                        cmd.Parameters.Add(":USER_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(ddlUserId.SelectedValue);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Booking inserted successfully.";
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
            txtBookingId.Text = "";
            txtPurchaseTime.Text = "";
            txtBookingDate.Text = "";
            ddlBookingStatus.SelectedIndex = 0;
            txtTotalAmount.Text = "";
            ddlUserId.SelectedIndex = 0;
        }
    }
}