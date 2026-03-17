using System;
using System.Configuration;
using System.Data;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class UserTicket : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["ConnectionString3"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlUsers.SelectedValue))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please select a user.";
                ClearUserDetails();
                GridView1.DataSource = null;
                GridView1.DataBind();
                return;
            }

            LoadUserDetails();
            LoadUserTickets();

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Report loaded successfully.";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlUsers.SelectedIndex = 0;
            lblMessage.Text = "";
            ClearUserDetails();
            GridView1.DataSource = null;
            GridView1.DataBind();
        }

        private void LoadUserDetails()
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string query = "SELECT USER_ID, USER_NAME, ADDRESS, EMAIL, PHONE " +
                               "FROM USERS WHERE USER_ID = :USER_ID";

                using (OracleCommand cmd = new OracleCommand(query, con))
                {
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(ddlUsers.SelectedValue);

                    con.Open();
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblUserId.Text = dr["USER_ID"].ToString();
                            lblUserName.Text = dr["USER_NAME"].ToString();
                            lblAddress.Text = dr["ADDRESS"].ToString();
                            lblEmail.Text = dr["EMAIL"].ToString();
                            lblPhone.Text = dr["PHONE"].ToString();
                        }
                    }
                }
            }
        }

        private void LoadUserTickets()
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string query = @"SELECT 
                                    b.BOOKING_ID,
                                    b.PURCHASE_TIME,
                                    b.BOOKING_DATE,
                                    b.BOOKING_STATUS,
                                    b.TOTAL_AMOUNT,
                                    t.TICKET_ID,
                                    t.SEAT_NUMBER,
                                    t.SEAT_CATEGORY,
                                    t.TICKET_PRICE
                                 FROM BOOKING b
                                 JOIN TICKET t ON b.BOOKING_ID = t.BOOKING_ID
                                 WHERE b.USER_ID = :USER_ID
                                   AND b.BOOKING_DATE >= ADD_MONTHS(SYSDATE, -6)
                                 ORDER BY b.BOOKING_DATE DESC, b.PURCHASE_TIME DESC";

                using (OracleCommand cmd = new OracleCommand(query, con))
                {
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(ddlUsers.SelectedValue);

                    using (OracleDataAdapter da = new OracleDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        GridView1.DataSource = dt;
                        GridView1.DataBind();
                    }
                }
            }
        }

        private void ClearUserDetails()
        {
            lblUserId.Text = "-";
            lblUserName.Text = "-";
            lblAddress.Text = "-";
            lblEmail.Text = "-";
            lblPhone.Text = "-";
        }
    }
}