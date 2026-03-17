<%@ Page Title="User Ticket Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserTicket.aspx.cs" Inherits="CourseWork.UserTicket" %>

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

    <div class="page-title">User Ticket Report</div>

    <div class="card">
        <div class="section-title">Filter</div>

        <table class="form-table">
            <tr>
                <td class="label-cell">Select User</td>
                <td>
                    <asp:DropDownList ID="ddlUsers" runat="server" CssClass="input-box"
                        DataSourceID="SqlDataSourceUsers"
                        DataTextField="USER_NAME"
                        DataValueField="USER_ID"
                        AppendDataBoundItems="True">
                        <asp:ListItem Value="">-- Select User --</asp:ListItem>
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
        <div class="section-title">Selected User Details</div>
        <div class="summary-box">
            <strong>User ID:</strong> <asp:Label ID="lblUserId" runat="server" Text="-"></asp:Label><br />
            <strong>User Name:</strong> <asp:Label ID="lblUserName" runat="server" Text="-"></asp:Label><br />
            <strong>Address:</strong> <asp:Label ID="lblAddress" runat="server" Text="-"></asp:Label><br />
            <strong>Email:</strong> <asp:Label ID="lblEmail" runat="server" Text="-"></asp:Label><br />
            <strong>Phone:</strong> <asp:Label ID="lblPhone" runat="server" Text="-"></asp:Label>
        </div>
    </div>

    <div class="card">
        <div class="section-title">Tickets Bought During Last 6 Months</div>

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
                    <asp:BoundField DataField="BOOKING_ID" HeaderText="BOOKING_ID" />
                    <asp:BoundField DataField="PURCHASE_TIME" HeaderText="PURCHASE_TIME" />
                    <asp:BoundField DataField="BOOKING_DATE" HeaderText="BOOKING_DATE" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="BOOKING_STATUS" HeaderText="BOOKING_STATUS" />
                    <asp:BoundField DataField="TOTAL_AMOUNT" HeaderText="TOTAL_AMOUNT" />
                    <asp:BoundField DataField="TICKET_ID" HeaderText="TICKET_ID" />
                    <asp:BoundField DataField="SEAT_NUMBER" HeaderText="SEAT_NUMBER" />
                    <asp:BoundField DataField="SEAT_CATEGORY" HeaderText="SEAT_CATEGORY" />
                    <asp:BoundField DataField="TICKET_PRICE" HeaderText="TICKET_PRICE" />
                </Columns>
                <HeaderStyle BackColor="#1565C0" Font-Bold="True" ForeColor="White" />
                <RowStyle BackColor="White" ForeColor="#333333" />
            </asp:GridView>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSourceUsers" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString3 %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString3.ProviderName %>"
        SelectCommand="SELECT USER_ID, USER_NAME FROM USERS ORDER BY USER_NAME">
    </asp:SqlDataSource>

</asp:Content>