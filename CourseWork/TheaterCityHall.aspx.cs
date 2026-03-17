using System;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class TheaterCityHall : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["ConnectionString3"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnInsertTheatre_Click(object sender, EventArgs e)
        {
            try
            {
                using (OracleConnection con = new OracleConnection(conStr))
                {
                    string query = "INSERT INTO THEATRE_TICKET (THEATER_ID, THEATER_NAME, THEATER_CITYHALL, TICKET_ID) " +
                                   "VALUES (:THEATER_ID, :THEATER_NAME, :THEATER_CITYHALL, :TICKET_ID)";

                    using (OracleCommand cmd = new OracleCommand(query, con))
                    {
                        cmd.Parameters.Add(":THEATER_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtTheaterId.Text);
                        cmd.Parameters.Add(":THEATER_NAME", OracleDbType.Varchar2).Value = txtTheaterName.Text;
                        cmd.Parameters.Add(":THEATER_CITYHALL", OracleDbType.Varchar2).Value = txtTheaterCityHall.Text;
                        cmd.Parameters.Add(":TICKET_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtTheaterTicketId.Text);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblTheatreMessage.ForeColor = System.Drawing.Color.Green;
                lblTheatreMessage.Text = "Theatre inserted successfully.";
                ClearTheatreFields();
                GridViewTheatre.DataBind();
            }
            catch (Exception ex)
            {
                lblTheatreMessage.ForeColor = System.Drawing.Color.Red;
                lblTheatreMessage.Text = ex.Message;
            }
        }

        protected void btnClearTheatre_Click(object sender, EventArgs e)
        {
            ClearTheatreFields();
            lblTheatreMessage.Text = "";
        }

        protected void btnInsertHall_Click(object sender, EventArgs e)
        {
            try
            {
                using (OracleConnection con = new OracleConnection(conStr))
                {
                    string query = "INSERT INTO HALL_TICKET (HALL_ID, HALL_NUMBER, HALL_CAPACITY, TICKET_ID) " +
                                   "VALUES (:HALL_ID, :HALL_NUMBER, :HALL_CAPACITY, :TICKET_ID)";

                    using (OracleCommand cmd = new OracleCommand(query, con))
                    {
                        cmd.Parameters.Add(":HALL_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtHallId.Text);
                        cmd.Parameters.Add(":HALL_NUMBER", OracleDbType.Varchar2).Value = txtHallNumber.Text;
                        cmd.Parameters.Add(":HALL_CAPACITY", OracleDbType.Decimal).Value = Convert.ToDecimal(txtHallCapacity.Text);
                        cmd.Parameters.Add(":TICKET_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtHallTicketId.Text);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblHallMessage.ForeColor = System.Drawing.Color.Green;
                lblHallMessage.Text = "Hall inserted successfully.";
                ClearHallFields();
                GridViewHall.DataBind();
            }
            catch (Exception ex)
            {
                lblHallMessage.ForeColor = System.Drawing.Color.Red;
                lblHallMessage.Text = ex.Message;
            }
        }

        protected void btnClearHall_Click(object sender, EventArgs e)
        {
            ClearHallFields();
            lblHallMessage.Text = "";
        }

        private void ClearTheatreFields()
        {
            txtTheaterId.Text = "";
            txtTheaterName.Text = "";
            txtTheaterCityHall.Text = "";
            txtTheaterTicketId.Text = "";
        }

        private void ClearHallFields()
        {
            txtHallId.Text = "";
            txtHallNumber.Text = "";
            txtHallCapacity.Text = "";
            txtHallTicketId.Text = "";
        }
    }
}