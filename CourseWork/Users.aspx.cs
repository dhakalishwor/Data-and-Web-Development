using System;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class WebForm1 : System.Web.UI.Page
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
                    string query = "INSERT INTO USERS (USER_ID, USER_NAME, ADDRESS, EMAIL, PHONE, PASSWORD) " +
                                   "VALUES (:USER_ID, :USER_NAME, :ADDRESS, :EMAIL, :PHONE, :PASSWORD)";

                    using (OracleCommand cmd = new OracleCommand(query, con))
                    {
                        cmd.Parameters.Add(":USER_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtUserId.Text);
                        cmd.Parameters.Add(":USER_NAME", OracleDbType.Varchar2).Value = txtUserName.Text;
                        cmd.Parameters.Add(":ADDRESS", OracleDbType.Varchar2).Value = txtAddress.Text;
                        cmd.Parameters.Add(":EMAIL", OracleDbType.Varchar2).Value = txtEmail.Text;
                        cmd.Parameters.Add(":PHONE", OracleDbType.Varchar2).Value = txtPhone.Text;
                        cmd.Parameters.Add(":PASSWORD", OracleDbType.Varchar2).Value = txtPassword.Text;

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "User inserted successfully.";
                ClearFields();
                GridView1.DataBind();
                Chart1.DataBind();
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
            txtUserId.Text = "";
            txtUserName.Text = "";
            txtAddress.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtPassword.Text = "";
        }
    }
}