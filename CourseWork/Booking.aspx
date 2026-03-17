<%@ Page Title="Booking" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="CourseWork.Booking" %>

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

    <div class="page-title">Booking Management System</div>

    <div class="card">
        <div class="section-title">Add New Booking</div>

        <table class="form-table">
            <tr>
                <td class="label-cell">BOOKING_ID</td>
                <td>
                    <asp:TextBox ID="txtBookingId" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">PURCHASE_TIME</td>
                <td>
                    <asp:TextBox ID="txtPurchaseTime" runat="server" CssClass="input-box" placeholder="e.g. 2026-03-01 10:30:00"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">BOOKING_DATE</td>
                <td>
                    <asp:TextBox ID="txtBookingDate" runat="server" CssClass="input-box" TextMode="Date"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">BOOKING_STATUS</td>
                <td>
                    <asp:DropDownList ID="ddlBookingStatus" runat="server" CssClass="input-box">
                        <asp:ListItem Text="-- Select Status --" Value=""></asp:ListItem>
                        <asp:ListItem Text="Confirmed" Value="Confirmed"></asp:ListItem>
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="label-cell">TOTAL_AMOUNT</td>
                <td>
                    <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">USER_ID</td>
                <td>
                    <asp:DropDownList ID="ddlUserId" runat="server" CssClass="input-box"
                        DataSourceID="SqlDataSourceUsers"
                        DataTextField="USER_NAME"
                        DataValueField="USER_ID"
                        AppendDataBoundItems="True">
                        <asp:ListItem Text="-- Select User --" Value=""></asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <asp:Button ID="btnInsert" runat="server" Text="Insert Booking" CssClass="btn" OnClick="btnInsert_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="False" />
                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
                </td>
            </tr>
        </table>
    </div>

    <div class="card">
        <div class="section-title">Booking List</div>

        <div class="grid-wrapper">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="BOOKING_ID"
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
                    <asp:BoundField DataField="BOOKING_ID" HeaderText="BOOKING_ID" ReadOnly="True" SortExpression="BOOKING_ID" />
                    <asp:BoundField DataField="PURCHASE_TIME" HeaderText="PURCHASE_TIME" SortExpression="PURCHASE_TIME" />
                    <asp:BoundField DataField="BOOKING_DATE" HeaderText="BOOKING_DATE" SortExpression="BOOKING_DATE" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="BOOKING_STATUS" HeaderText="BOOKING_STATUS" SortExpression="BOOKING_STATUS" />
                    <asp:BoundField DataField="TOTAL_AMOUNT" HeaderText="TOTAL_AMOUNT" SortExpression="TOTAL_AMOUNT" />
                    <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" SortExpression="USER_ID" />
                </Columns>
                <HeaderStyle BackColor="#1565C0" Font-Bold="True" ForeColor="White" />
                <RowStyle BackColor="White" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#DBEAFE" ForeColor="Black" />
            </asp:GridView>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSourceUsers" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString3 %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString3.ProviderName %>"
        SelectCommand="SELECT USER_ID, USER_NAME FROM USERS ORDER BY USER_NAME">
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString3 %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString3.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;BOOKING&quot;"
        DeleteCommand="DELETE FROM &quot;BOOKING&quot; WHERE &quot;BOOKING_ID&quot; = :BOOKING_ID"
        UpdateCommand="UPDATE &quot;BOOKING&quot; SET &quot;PURCHASE_TIME&quot; = :PURCHASE_TIME, &quot;BOOKING_DATE&quot; = :BOOKING_DATE, &quot;BOOKING_STATUS&quot; = :BOOKING_STATUS, &quot;TOTAL_AMOUNT&quot; = :TOTAL_AMOUNT, &quot;USER_ID&quot; = :USER_ID WHERE &quot;BOOKING_ID&quot; = :BOOKING_ID">
        <DeleteParameters>
            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="PURCHASE_TIME" Type="String" />
            <asp:Parameter Name="BOOKING_DATE" Type="DateTime" />
            <asp:Parameter Name="BOOKING_STATUS" Type="String" />
            <asp:Parameter Name="TOTAL_AMOUNT" Type="Decimal" />
            <asp:Parameter Name="USER_ID" Type="Decimal" />
            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>