<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CourseWork._Default" %>
<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style type="text/css">
        .hero {
            background: linear-gradient(135deg, #0d47a1, #42a5f5);
            color: white;
            padding: 30px;
            border-radius: 14px;
            margin-bottom: 25px;
            box-shadow: 0 4px 14px rgba(0,0,0,0.12);
        }

        .hero h1 {
            margin: 0 0 10px 0;
            font-size: 34px;
        }

        .hero p {
            margin: 0;
            font-size: 16px;
        }

        .section-title {
            font-size: 24px;
            font-weight: bold;
            color: #0d47a1;
            margin: 25px 0 15px 0;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-bottom: 30px;
        }

        .menu-card {
            background: #ffffff;
            border-radius: 12px;
            padding: 22px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            text-align: center;
            transition: 0.3s;
        }

        .menu-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.14);
        }

        .menu-card a {
            text-decoration: none;
            color: #1565c0;
            font-size: 20px;
            font-weight: bold;
        }

        .menu-card p {
            margin-top: 10px;
            font-size: 14px;
            color: #555;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 18px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            border-radius: 12px;
            padding: 22px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            text-align: center;
        }

        .stat-title {
            font-size: 16px;
            color: #666;
            margin-bottom: 10px;
        }

        .stat-value {
            font-size: 34px;
            font-weight: bold;
            color: #0d47a1;
        }

        .chart-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            margin-bottom: 20px;
        }

        .small-note {
            color: #666;
            font-size: 13px;
            margin-top: 8px;
        }

        @media screen and (max-width: 1000px) {
            .menu-grid, .dashboard-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media screen and (max-width: 650px) {
            .menu-grid, .dashboard-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>

    <div class="hero">
        <h1>Movie Ticket Booking Dashboard</h1>
        <p>Welcome to the homepage of the database application. Manage basic webforms and access reports from one place.</p>
    </div>

    <div class="section-title">Options Menu</div>
    <div class="menu-grid">
        <div class="menu-card">
            <a href="Users.aspx">User Details</a>
            <p>Add, update and delete user information.</p>
        </div>

        <div class="menu-card">
            <a href="TheaterCityHall.aspx">Theatercityhall Details</a>
            <p>Manage theatre and hall information.</p>
        </div>

        <div class="menu-card">
            <a href="Showtimes.aspx">Showtimes Details</a>
            <p>Manage date, time and base price of shows.</p>
        </div>

        <div class="menu-card">
            <a href="Movies.aspx">Movie Details</a>
            <p>Manage movie title, duration, genre and language.</p>
        </div>

        <div class="menu-card">
            <a href="Tickets.aspx">Ticket Details</a>
            <p>Manage seats, prices and related booking details.</p>
        </div>

        <div class="menu-card">
            <a href="UserTicket.aspx">User Ticket Report</a>
            <p>Complex webform for user ticket details.</p>
        </div>

        <div class="menu-card">
            <a href="TheaterCityHallMovie.aspx">TheaterCityHall Movie</a>
            <p>Complex webform for theatre, movie and showtime details.</p>
        </div>

        <div class="menu-card">
            <a href="MovieOccupancyPerformer.aspx">Occupancy Performer</a>
            <p>Top 3 theatrecityhall by seat occupancy percentage.</p>
        </div>

        <div class="menu-card">
            <a href="Default.aspx">Home</a>
            <p>Return to the dashboard homepage.</p>
        </div>
    </div>

    <div class="section-title">Attractive Graphical Dashboard</div>
    <div class="dashboard-grid">
        <div class="stat-card">
            <div class="stat-title">Total Users</div>
            <div class="stat-value">
                <asp:Label ID="lblUsers" runat="server" Text="0"></asp:Label>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-title">Total Movies</div>
            <div class="stat-value">
                <asp:Label ID="lblMovies" runat="server" Text="0"></asp:Label>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-title">Total Showtimes</div>
            <div class="stat-value">
                <asp:Label ID="lblShowtimes" runat="server" Text="0"></asp:Label>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-title">Total Tickets</div>
            <div class="stat-value">
                <asp:Label ID="lblTickets" runat="server" Text="0"></asp:Label>
            </div>
        </div>
    </div>

    <div class="chart-card">
        <div class="section-title">System Overview Chart</div>
        <asp:Chart ID="Chart1" runat="server" Width="900px" Height="380px">
            <Series>
                <asp:Series Name="Series1" ChartType="Column"></asp:Series>
            </Series>
            <ChartAreas>
                <asp:ChartArea Name="ChartArea1"></asp:ChartArea>
            </ChartAreas>
            <Legends>
                <asp:Legend Name="Legend1"></asp:Legend>
            </Legends>
        </asp:Chart>
        <div class="small-note">This chart shows the current totals of the main database entities.</div>
    </div>

</asp:Content>