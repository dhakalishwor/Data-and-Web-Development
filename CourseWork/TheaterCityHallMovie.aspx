<%@ Page Title="TheaterCityHall Movie Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallMovie.aspx.cs" Inherits="CourseWork.TheaterCityHallMovie" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style type="text/css">
        .page-title {
            text-align: center;
            font-size: 32px;
            font-weight: bold;
            color: #0d47a1;
            margin-bottom: 25px;
        }

        .card {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            padding: 20px;
            margin-bottom: 25px;
        }

        .section-title {
            font-size: 22px;
            font-weight: bold;
            color: #1565c0;
            margin-bottom: 15px;
            border-left: 5px solid #1565c0;
            padding-left: 10px;
        }

        .form-table {
            width: 100%;
            border-collapse: collapse;
        }

        .form-table td {
            padding: 10px;
            vertical-align: middle;
        }

        .label-cell {
            width: 180px;
            font-weight: bold;
            color: #222;
        }

        .input-box {
            width: 95%;
            padding: 8px 10px;
            border: 1px solid #cfd8dc;
            border-radius: 6px;
            font-size: 14px;
        }

        .btn {
            display: inline-block;
            margin-right: 10px;
            padding: 10px 16px;
            background: #1976d2;
            color: white;
            text-decoration: none;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn:hover {
            background: #0d47a1;
        }

        .btn-secondary {
            background: #78909c;
        }

        .btn-secondary:hover {
            background: #546e7a;
        }

        .grid-wrapper {
            overflow-x: auto;
        }

        .message-label {
            display: inline-block;
            margin-top: 10px;
            font-weight: bold;
        }

        .summary-box {
            background: #f8fbff;
            border: 1px solid #d9e2ec;
            border-radius: 8px;
            padding: 15px;
            line-height: 1.9;
        }
    </style>

    <div class="page-title">TheaterCityHall Movie Report</div>

    <div class="card">
        <div class="section-title">Filter</div>

        <table class="form-table">
            <tr>
                <td class="label-cell">Select Theatre</td>
                <td>
                    <asp:DropDownList ID="ddlTheatre" runat="server" CssClass="input-box"
                        DataSourceID="SqlDataSourceTheatre"
                        DataTextField="THEATER_NAME"
                        DataValueField="THEATER_ID"
                        AppendDataBoundItems="True">
                        <asp:ListItem Value="">-- Select Theatre --</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="label-cell"></td>
                <td>
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="False" />
                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
                </td>
            </tr>
        </table>
    </div>

    <div class="card">
        <div class="section-title">Selected Theatre Details</div>
        <div class="summary-box">
            <strong>Theatre ID:</strong> <asp:Label ID="lblTheaterId" runat="server" Text="-"></asp:Label><br />
            <strong>Theatre Name:</strong> <asp:Label ID="lblTheaterName" runat="server" Text="-"></asp:Label><br />
            <strong>City Hall:</strong> <asp:Label ID="lblTheaterCityHall" runat="server" Text="-"></asp:Label>
        </div>
    </div>

    <div class="card">
        <div class="section-title">Movie and Showtime Details</div>

        <div class="grid-wrapper">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                Width="100%"
                CellPadding="10"
                GridLines="None"
                BackColor="White"
                BorderStyle="Solid"
                BorderWidth="1px"
                BorderColor="#D9E2EC">
                <AlternatingRowStyle BackColor="#F8FBFF" />
                <Columns>
                    <asp:BoundField DataField="MOVIE_ID" HeaderText="MOVIE_ID" />
                    <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE_TITLE" />
                    <asp:BoundField DataField="DURATION" HeaderText="DURATION" />
                    <asp:BoundField DataField="RELEASE_DATE" HeaderText="RELEASE_DATE" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="GENRE" HeaderText="GENRE" />
                    <asp:BoundField DataField="LANGUAGE" HeaderText="LANGUAGE" />
                    <asp:BoundField DataField="SHOW_ID" HeaderText="SHOW_ID" />
                    <asp:BoundField DataField="SHOW_DATE" HeaderText="SHOW_DATE" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="SHOW_TIME" HeaderText="SHOW_TIME" />
                    <asp:BoundField DataField="BASE_PRICE" HeaderText="BASE_PRICE" />
                    <asp:BoundField DataField="IS_HOLIDAY" HeaderText="IS_HOLIDAY" />
                </Columns>
                <HeaderStyle BackColor="#1565C0" Font-Bold="True" ForeColor="White" />
                <RowStyle BackColor="White" ForeColor="#333333" />
            </asp:GridView>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSourceTheatre" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString3 %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString3.ProviderName %>"
        SelectCommand="SELECT THEATER_ID, THEATER_NAME FROM THEATRE_TICKET ORDER BY THEATER_NAME">
    </asp:SqlDataSource>

</asp:Content>