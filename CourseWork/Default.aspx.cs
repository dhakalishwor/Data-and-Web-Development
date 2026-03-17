using System;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;
using System.Web.UI.DataVisualization.Charting;

namespace CourseWork
{
    public partial class _Default : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["ConnectionString3"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardCounts();
                LoadChart();
            }
        }

        private void LoadDashboardCounts()
        {
            lblUsers.Text = SafeGetCount("SELECT COUNT(*) FROM USERS");
            lblMovies.Text = SafeGetCount("SELECT COUNT(*) FROM MOVIE_TICKET");
            lblShowtimes.Text = SafeGetCount("SELECT COUNT(*) FROM BOOKING_SHOW");
            lblTickets.Text = SafeGetCount("SELECT COUNT(*) FROM TICKET");
        }

        private string SafeGetCount(string query)
        {
            try
            {
                using (OracleConnection con = new OracleConnection(conStr))
                using (OracleCommand cmd = new OracleCommand(query, con))
                {
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    return (result == null || result == DBNull.Value) ? "0" : result.ToString();
                }
            }
            catch
            {
                return "0";
            }
        }

        private void LoadChart()
        {
            Chart1.Series["Series1"].Points.Clear();
            Chart1.Series["Series1"].IsValueShownAsLabel = true;
            Chart1.ChartAreas["ChartArea1"].AxisX.Title = "Tables";
            Chart1.ChartAreas["ChartArea1"].AxisY.Title = "Total Records";
            Chart1.ChartAreas["ChartArea1"].AxisX.Interval = 1;

            AddChartPoint("Users", SafeGetCountAsInt("SELECT COUNT(*) FROM USERS"));
            AddChartPoint("Movies", SafeGetCountAsInt("SELECT COUNT(*) FROM MOVIE_TICKET"));
            AddChartPoint("Showtimes", SafeGetCountAsInt("SELECT COUNT(*) FROM BOOKING_SHOW"));
            AddChartPoint("Tickets", SafeGetCountAsInt("SELECT COUNT(*) FROM TICKET"));
        }

        private int SafeGetCountAsInt(string query)
        {
            try
            {
                using (OracleConnection con = new OracleConnection(conStr))
                using (OracleCommand cmd = new OracleCommand(query, con))
                {
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    if (result == null || result == DBNull.Value)
                        return 0;

                    return Convert.ToInt32(result);
                }
            }
            catch
            {
                return 0;
            }
        }

        private void AddChartPoint(string label, int value)
        {
            Chart1.Series["Series1"].Points.AddXY(label, value);
        }
    }
}