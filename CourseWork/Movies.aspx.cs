using System;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class Movies : System.Web.UI.Page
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
                    string query = "INSERT INTO MOVIE_TICKET (MOVIE_ID, MOVIE_TITLE, DURATION, RELEASE_DATE, GENRE, LANGUAGE, TICKET_ID) " +
                                   "VALUES (:MOVIE_ID, :MOVIE_TITLE, :DURATION, :RELEASE_DATE, :GENRE, :LANGUAGE, :TICKET_ID)";

                    using (OracleCommand cmd = new OracleCommand(query, con))
                    {
                        cmd.Parameters.Add(":MOVIE_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtMovieId.Text);
                        cmd.Parameters.Add(":MOVIE_TITLE", OracleDbType.Varchar2).Value = txtMovieTitle.Text;
                        cmd.Parameters.Add(":DURATION", OracleDbType.Decimal).Value = Convert.ToDecimal(txtDuration.Text);
                        cmd.Parameters.Add(":RELEASE_DATE", OracleDbType.Date).Value = Convert.ToDateTime(txtReleaseDate.Text);
                        cmd.Parameters.Add(":GENRE", OracleDbType.Varchar2).Value = txtGenre.Text;
                        cmd.Parameters.Add(":LANGUAGE", OracleDbType.Varchar2).Value = txtLanguage.Text;
                        cmd.Parameters.Add(":TICKET_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(txtTicketId.Text);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Movie inserted successfully.";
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
            txtMovieId.Text = "";
            txtMovieTitle.Text = "";
            txtDuration.Text = "";
            txtReleaseDate.Text = "";
            txtGenre.Text = "";
            txtLanguage.Text = "";
            txtTicketId.Text = "";
        }
    }
}