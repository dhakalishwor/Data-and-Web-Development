<%@ Page Title="Movies" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Movies.aspx.cs" Inherits="CourseWork.Movies" %>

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

    <div class="page-title">Movies Management System</div>

    <div class="card">
        <div class="section-title">Add New Movie</div>

        <table class="form-table">
            <tr>
                <td class="label-cell">MOVIE_ID</td>
                <td>
                    <asp:TextBox ID="txtMovieId" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">MOVIE_TITLE</td>
                <td>
                    <asp:TextBox ID="txtMovieTitle" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">DURATION</td>
                <td>
                    <asp:TextBox ID="txtDuration" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">RELEASE_DATE</td>
                <td>
                    <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="input-box" TextMode="Date"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">GENRE</td>
                <td>
                    <asp:TextBox ID="txtGenre" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">LANGUAGE</td>
                <td>
                    <asp:TextBox ID="txtLanguage" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="label-cell">TICKET_ID</td>
                <td>
                    <asp:TextBox ID="txtTicketId" runat="server" CssClass="input-box"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <asp:Button ID="btnInsert" runat="server" Text="Insert Movie" CssClass="btn" OnClick="btnInsert_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="False" />
                    <br />
                    <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
                </td>
            </tr>
        </table>
    </div>

    <div class="card">
        <div class="section-title">Movies List</div>

        <div class="grid-wrapper">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="MOVIE_ID"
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
                    <asp:BoundField DataField="MOVIE_ID" HeaderText="MOVIE_ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                    <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE_TITLE" SortExpression="MOVIE_TITLE" />
                    <asp:BoundField DataField="DURATION" HeaderText="DURATION" SortExpression="DURATION" />
                    <asp:BoundField DataField="RELEASE_DATE" HeaderText="RELEASE_DATE" SortExpression="RELEASE_DATE" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="GENRE" HeaderText="GENRE" SortExpression="GENRE" />
                    <asp:BoundField DataField="LANGUAGE" HeaderText="LANGUAGE" SortExpression="LANGUAGE" />
                    <asp:BoundField DataField="TICKET_ID" HeaderText="TICKET_ID" SortExpression="TICKET_ID" />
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
        SelectCommand="SELECT * FROM &quot;MOVIE_TICKET&quot;"
        DeleteCommand="DELETE FROM &quot;MOVIE_TICKET&quot; WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID"
        UpdateCommand="UPDATE &quot;MOVIE_TICKET&quot; SET &quot;MOVIE_TITLE&quot; = :MOVIE_TITLE, &quot;DURATION&quot; = :DURATION, &quot;RELEASE_DATE&quot; = :RELEASE_DATE, &quot;GENRE&quot; = :GENRE, &quot;LANGUAGE&quot; = :LANGUAGE, &quot;TICKET_ID&quot; = :TICKET_ID WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID">
        <DeleteParameters>
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
            <asp:Parameter Name="DURATION" Type="Decimal" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
            <asp:Parameter Name="GENRE" Type="String" />
            <asp:Parameter Name="LANGUAGE" Type="String" />
            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
        </UpdateParameters>
    </asp:SqlDataSource>

</asp:Content>