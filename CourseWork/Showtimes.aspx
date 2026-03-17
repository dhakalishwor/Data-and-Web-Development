<%@ Page Title="Showtimes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Showtimes.aspx.cs" Inherits="CourseWork.Showtimes" %>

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
    </style>

    <div class="page-title">Showtimes Management System</div>

    <div class="card">
        <div class="section-title">Add New Showtime</div>

        <table class="form-table">
            <tr>
                <td class="label-cell">SHOW_ID</td>
                <td>
                    <asp:TextBox ID="txtShowId" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">SHOW_DATE</td>
                <td>
                    <asp:TextBox ID="txtShowDate" runat="server" CssClass="input-box" TextMode="Date"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">SHOW_TIME</td>
                <td>
                    <asp:TextBox ID="txtShowTime" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">BASE_PRICE</td>
                <td>
                    <asp:TextBox ID="txtBasePrice" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">IS_HOLIDAY</td>
                <td>
                    <asp:TextBox ID="txtIsHoliday" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">BOOKING_ID</td>
                <td>
                    <asp:TextBox ID="txtBookingId" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <asp:Button ID="btnInsert" runat="server" Text="Insert Showtime" CssClass="btn" OnClick="btnInsert_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="False" />
                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
                </td>
            </tr>
        </table>
    </div>

    <div class="card">
        <div class="section-title">Showtimes List</div>

        <div class="grid-wrapper">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="SHOW_ID"
                DataSourceID="SqlDataSource1"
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
                    <asp:BoundField DataField="SHOW_ID" HeaderText="SHOW_ID" ReadOnly="True" SortExpression="SHOW_ID" />
                    <asp:BoundField DataField="SHOW_DATE" HeaderText="SHOW_DATE" SortExpression="SHOW_DATE" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="SHOW_TIME" HeaderText="SHOW_TIME" SortExpression="SHOW_TIME" />
                    <asp:BoundField DataField="BASE_PRICE" HeaderText="BASE_PRICE" SortExpression="BASE_PRICE" />
                    <asp:BoundField DataField="IS_HOLIDAY" HeaderText="IS_HOLIDAY" SortExpression="IS_HOLIDAY" />
                    <asp:BoundField DataField="BOOKING_ID" HeaderText="BOOKING_ID" SortExpression="BOOKING_ID" />
                </Columns>
                <HeaderStyle BackColor="#1565C0" Font-Bold="True" ForeColor="White" />
                <RowStyle BackColor="White" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#DBEAFE" ForeColor="Black" />
            </asp:GridView>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString3 %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString3.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;BOOKING_SHOW&quot;"
        DeleteCommand="DELETE FROM &quot;BOOKING_SHOW&quot; WHERE &quot;SHOW_ID&quot; = :SHOW_ID"
        UpdateCommand="UPDATE &quot;BOOKING_SHOW&quot; SET &quot;SHOW_DATE&quot; = :SHOW_DATE, &quot;SHOW_TIME&quot; = :SHOW_TIME, &quot;BASE_PRICE&quot; = :BASE_PRICE, &quot;IS_HOLIDAY&quot; = :IS_HOLIDAY, &quot;BOOKING_ID&quot; = :BOOKING_ID WHERE &quot;SHOW_ID&quot; = :SHOW_ID">
        <DeleteParameters>
            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="String" />
            <asp:Parameter Name="BASE_PRICE" Type="Decimal" />
            <asp:Parameter Name="IS_HOLIDAY" Type="Decimal" />
            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>