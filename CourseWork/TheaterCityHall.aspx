<%@ Page Title="Theater City Hall" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHall.aspx.cs" Inherits="CourseWork.TheaterCityHall" %>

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

        .grid-wrapper {
            overflow-x: auto;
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

        .message-label {
            display: inline-block;
            margin-top: 10px;
            font-weight: bold;
        }
    </style>

    <div class="page-title">Theater City Hall Management</div>

    <div class="card">
        <div class="section-title">Add New Theatre</div>
        <table class="form-table">
            <tr>
                <td class="label-cell">THEATER_ID</td>
                <td><asp:TextBox ID="txtTheaterId" runat="server" CssClass="input-box"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="label-cell">THEATER_NAME</td>
                <td><asp:TextBox ID="txtTheaterName" runat="server" CssClass="input-box"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="label-cell">THEATER_CITYHALL</td>
                <td><asp:TextBox ID="txtTheaterCityHall" runat="server" CssClass="input-box"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="label-cell">TICKET_ID</td>
                <td><asp:TextBox ID="txtTheaterTicketId" runat="server" CssClass="input-box"></asp:TextBox></td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <asp:Button ID="btnInsertTheatre" runat="server" Text="Insert Theatre" CssClass="btn" OnClick="btnInsertTheatre_Click" />
                    <asp:Button ID="btnClearTheatre" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearTheatre_Click" CausesValidation="False" />
                    <br />
                    <asp:Label ID="lblTheatreMessage" runat="server" CssClass="message-label"></asp:Label>
                </td>
            </tr>
        </table>
    </div>

    <div class="card">
        <div class="section-title">Theatre List</div>
        <div class="grid-wrapper">
            <asp:GridView ID="GridViewTheatre" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="THEATER_ID"
                DataSourceID="SqlDataSourceTheatre"
                Width="100%"
                CellPadding="10"
                GridLines="None"
                BackColor="White"
                BorderStyle="Solid"
                BorderWidth="1px"
                BorderColor="#D9E2EC">
                <AlternatingRowStyle BackColor="#F8FBFF" />
                <Columns>
                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                    <asp:BoundField DataField="THEATER_ID" HeaderText="THEATER_ID" ReadOnly="True" />
                    <asp:BoundField DataField="THEATER_NAME" HeaderText="THEATER_NAME" />
                    <asp:BoundField DataField="THEATER_CITYHALL" HeaderText="THEATER_CITYHALL" />
                    <asp:BoundField DataField="TICKET_ID" HeaderText="TICKET_ID" />
                </Columns>
                <HeaderStyle BackColor="#1565C0" Font-Bold="True" ForeColor="White" />
                <RowStyle BackColor="White" ForeColor="#333333" />
            </asp:GridView>
        </div>
    </div>

    <div class="card">
        <div class="section-title">Add New Hall</div>
        <table class="form-table">
            <tr>
                <td class="label-cell">HALL_ID</td>
                <td><asp:TextBox ID="txtHallId" runat="server" CssClass="input-box"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="label-cell">HALL_NUMBER</td>
                <td><asp:TextBox ID="txtHallNumber" runat="server" CssClass="input-box"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="label-cell">HALL_CAPACITY</td>
                <td><asp:TextBox ID="txtHallCapacity" runat="server" CssClass="input-box"></asp:TextBox></td>
            </tr>
            <tr>
                <td class="label-cell">TICKET_ID</td>
                <td><asp:TextBox ID="txtHallTicketId" runat="server" CssClass="input-box"></asp:TextBox></td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <asp:Button ID="btnInsertHall" runat="server" Text="Insert Hall" CssClass="btn" OnClick="btnInsertHall_Click" />
                    <asp:Button ID="btnClearHall" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClearHall_Click" CausesValidation="False" />
                    <br />
                    <asp:Label ID="lblHallMessage" runat="server" CssClass="message-label"></asp:Label>
                </td>
            </tr>
        </table>
    </div>

    <div class="card">
        <div class="section-title">Hall List</div>
        <div class="grid-wrapper">
            <asp:GridView ID="GridViewHall" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="HALL_ID"
                DataSourceID="SqlDataSourceHall"
                Width="100%"
                CellPadding="10"
                GridLines="None"
                BackColor="White"
                BorderStyle="Solid"
                BorderWidth="1px"
                BorderColor="#D9E2EC">
                <AlternatingRowStyle BackColor="#F8FBFF" />
                <Columns>
                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                    <asp:BoundField DataField="HALL_ID" HeaderText="HALL_ID" ReadOnly="True" />
                    <asp:BoundField DataField="HALL_NUMBER" HeaderText="HALL_NUMBER" />
                    <asp:BoundField DataField="HALL_CAPACITY" HeaderText="HALL_CAPACITY" />
                    <asp:BoundField DataField="TICKET_ID" HeaderText="TICKET_ID" />
                </Columns>
                <HeaderStyle BackColor="#1565C0" Font-Bold="True" ForeColor="White" />
                <RowStyle BackColor="White" ForeColor="#333333" />
            </asp:GridView>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSourceTheatre" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString3 %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString3.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;THEATRE_TICKET&quot;"
        DeleteCommand="DELETE FROM &quot;THEATRE_TICKET&quot; WHERE &quot;THEATER_ID&quot; = :THEATER_ID"
        UpdateCommand="UPDATE &quot;THEATRE_TICKET&quot; SET &quot;THEATER_NAME&quot; = :THEATER_NAME, &quot;THEATER_CITYHALL&quot; = :THEATER_CITYHALL, &quot;TICKET_ID&quot; = :TICKET_ID WHERE &quot;THEATER_ID&quot; = :THEATER_ID">
        <DeleteParameters>
            <asp:Parameter Name="THEATER_ID" Type="Decimal" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="THEATER_NAME" Type="String" />
            <asp:Parameter Name="THEATER_CITYHALL" Type="String" />
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
            <asp:Parameter Name="THEATER_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceHall" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString3 %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString3.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;HALL_TICKET&quot;"
        DeleteCommand="DELETE FROM &quot;HALL_TICKET&quot; WHERE &quot;HALL_ID&quot; = :HALL_ID"
        UpdateCommand="UPDATE &quot;HALL_TICKET&quot; SET &quot;HALL_NUMBER&quot; = :HALL_NUMBER, &quot;HALL_CAPACITY&quot; = :HALL_CAPACITY, &quot;TICKET_ID&quot; = :TICKET_ID WHERE &quot;HALL_ID&quot; = :HALL_ID">
        <DeleteParameters>
            <asp:Parameter Name="HALL_ID" Type="Decimal" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="HALL_NUMBER" Type="String" />
            <asp:Parameter Name="HALL_CAPACITY" Type="Decimal" />
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
            <asp:Parameter Name="HALL_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>