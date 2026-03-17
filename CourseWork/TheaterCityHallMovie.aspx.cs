using System;
using System.Configuration;
using System.Data;
using Oracle.ManagedDataAccess.Client;

namespace CourseWork
{
    public partial class TheaterCityHallMovie : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["ConnectionString3"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlTheatre.SelectedValue))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please select a theatre.";
                ClearTheatreDetails();
                GridView1.DataSource = null;
                GridView1.DataBind();
                return;
            }

            LoadTheatreDetails();
            LoadMovieShowtimeDetails();

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Report loaded successfully.";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddlTheatre.SelectedIndex = 0;
            lblMessage.Text = "";
            ClearTheatreDetails();
            GridView1.DataSource = null;
            GridView1.DataBind();
        }

        private void LoadTheatreDetails()
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string query = "SELECT THEATER_ID, THEATER_NAME, THEATER_CITYHALL " +
                               "FROM THEATRE_TICKET WHERE THEATER_ID = :THEATER_ID";

                using (OracleCommand cmd = new OracleCommand(query, con))
                {
                    cmd.Parameters.Add(":THEATER_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(ddlTheatre.SelectedValue);

                    con.Open();
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblTheaterId.Text = dr["THEATER_ID"].ToString();
                            lblTheaterName.Text = dr["THEATER_NAME"].ToString();
                            lblTheaterCityHall.Text = dr["THEATER_CITYHALL"].ToString();
                        }
                    }
                }
            }
        }

        private void LoadMovieShowtimeDetails()
        {
            using (OracleConnection con = new OracleConnection(conStr))
            {
                string query = @"SELECT
                                    m.MOVIE_ID,
                                    m.MOVIE_TITLE,
                                    m.DURATION,
                                    m.RELEASE_DATE,
                                    m.GENRE,
                                    m.LANGUAGE,
                                    bs.SHOW_ID,
                                    bs.SHOW_DATE,
                                    bs.SHOW_TIME,
                                    bs.BASE_PRICE,
                                    bs.IS_HOLIDAY
                                 FROM THEATRE_TICKET th
                                 JOIN TICKET t ON th.TICKET_ID = t.TICKET_ID
                                 JOIN MOVIE_TICKET m ON t.TICKET_ID = m.TICKET_ID
                                 JOIN BOOKING b ON t.BOOKING_ID = b.BOOKING_ID
                                 JOIN BOOKING_SHOW bs ON b.BOOKING_ID = bs.BOOKING_ID
                                 WHERE th.THEATER_ID = :THEATER_ID
                                 ORDER BY bs.SHOW_DATE, bs.SHOW_TIME";

                using (OracleCommand cmd = new OracleCommand(query, con))
                {
                    cmd.Parameters.Add(":THEATER_ID", OracleDbType.Decimal).Value = Convert.ToDecimal(ddlTheatre.SelectedValue);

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

        private void ClearTheatreDetails()
        {
            lblTheaterId.Text = "-";
            lblTheaterName.Text = "-";
            lblTheaterCityHall.Text = "-";
        }
    }
}