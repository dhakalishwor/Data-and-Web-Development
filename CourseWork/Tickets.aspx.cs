using System;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class Tickets : System.Web.UI.Page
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
                    string query = "INSERT INTO TICKET (TICKET_ID, SEAT_NUMBER, SEAT_CATEGORY, TICKET_PRICE, BOOKING_ID) " +
                                   "VALUES (:TICKET_ID, :SEAT_NUMBER, :SEAT_CATEGORY, :TICKET_PRICE, :BOOKING_ID)";

                    using (OracleCommand cmd = new OracleCommand(query, con))
                    {
                        cmd.Parameters.Add(":TICKET_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtTicketId.Text);
                        cmd.Parameters.Add(":SEAT_NUMBER", OracleDbType.Varchar2).Value = txtSeatNumber.Text;
                        cmd.Parameters.Add(":SEAT_CATEGORY", OracleDbType.Varchar2).Value = txtSeatCategory.Text;
                        cmd.Parameters.Add(":TICKET_PRICE", OracleDbType.Decimal).Value = Convert.ToDecimal(txtTicketPrice.Text);
                        cmd.Parameters.Add(":BOOKING_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtBookingId.Text);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Ticket inserted successfully.";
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
            txtTicketId.Text = "";
            txtSeatNumber.Text = "";
            txtSeatCategory.Text = "";
            txtTicketPrice.Text = "";
            txtBookingId.Text = "";
        }
    }
}