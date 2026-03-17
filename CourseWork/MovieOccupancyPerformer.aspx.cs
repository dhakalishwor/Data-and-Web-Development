using System;
using System.Configuration;
using System.Data;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class MovieOccupancyPerformer : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["ConnectionString3"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlMovie.SelectedValue))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please select a movie.";
                ClearMovieDetails();
                GridView1.DataSource = null;
                GridView1.DataBind();
                return;
            }

            LoadMovieDetails();
            LoadOccupancyReport();

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Report loaded successfully.";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlMovie.SelectedIndex = 0;
            lblMessage.Text = "";
            ClearMovieDetails();
            GridView1.DataSource = null;
            GridView1.DataBind();
        }

        private void LoadMovieDetails()
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string query = "SELECT MOVIE_ID, MOVIE_TITLE, GENRE, LANGUAGE " +
                               "FROM MOVIE_TICKET WHERE MOVIE_ID = :MOVIE_ID AND ROWNUM = 1";

                using (OracleCommand cmd = new OracleCommand(query, con))
                {
                    cmd.Parameters.Add(":MOVIE_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(ddlMovie.SelectedValue);

                    con.Open();
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblMovieId.Text = dr["MOVIE_ID"].ToString();
                            lblMovieTitle.Text = dr["MOVIE_TITLE"].ToString();
                            lblGenre.Text = dr["GENRE"].ToString();
                            lblLanguage.Text = dr["LANGUAGE"].ToString();
                        }
                    }
                }
            }
        }

        private void LoadOccupancyReport()
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string query = @"
                    SELECT * FROM (
                        SELECT
                            th.THEATER_ID,
                            th.THEATER_NAME,
                            th.THEATER_CITYHALL,
                            h.HALL_ID,
                            h.HALL_NUMBER,
                            h.HALL_CAPACITY,
                            COUNT(t.TICKET_ID) AS PAID_TICKETS,
                            ROUND((COUNT(t.TICKET_ID) * 100.0) / h.HALL_CAPACITY, 2) AS OCCUPANCY_PERCENTAGE
                        FROM MOVIE_TICKET m
                        JOIN TICKET t ON m.TICKET_ID = t.TICKET_ID
                        JOIN BOOKING b ON t.BOOKING_ID = b.BOOKING_ID
                        JOIN THEATRE_TICKET th ON t.TICKET_ID = th.TICKET_ID
                        JOIN HALL_TICKET h ON t.TICKET_ID = h.TICKET_ID
                        WHERE m.MOVIE_ID = :MOVIE_ID
                          AND UPPER(b.BOOKING_STATUS) = 'CONFIRMED'
                        GROUP BY
                            th.THEATER_ID,
                            th.THEATER_NAME,
                            th.THEATER_CITYHALL,
                            h.HALL_ID,
                            h.HALL_NUMBER,
                            h.HALL_CAPACITY
                        ORDER BY OCCUPANCY_PERCENTAGE DESC
                    )
                    WHERE ROWNUM <= 3";
    
                using (OracleCommand cmd = new OracleCommand(query, con))
                {
                    cmd.Parameters.Add(":MOVIE_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(ddlMovie.SelectedValue);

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

        private void ClearMovieDetails()
        {
            lblMovieId.Text = "-";
            lblMovieTitle.Text = "-";
            lblGenre.Text = "-";
            lblLanguage.Text = "-";
        }
    }
}