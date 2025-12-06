<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewRides.aspx.cs" Inherits="OLA.ViewRides" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <title>My Rides</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: linear-gradient(135deg, #0f172a, #1e293b);
            min-height: 100vh;
            font-family: 'Poppins', sans-serif;
        }

        .main-card {
            border-radius: 15px;
            background: #1e293b;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.5);
        }

        .header-bar {
            background: #2563eb;
            padding: 12px;
            border-radius: 10px 10px 0 0;
            color: #fff;
            font-size: 20px;
            font-weight: bold;
        }

        .gridview {
            background-color: white !important;
            color: black !important;
        }

        .gridview th {
            background: #334155 !important;
            color: white !important;
            text-align: center;
            padding: 10px;
        }

        .gridview td {
            background: white !important;
            color: black !important;
            text-align: center;
            padding: 10px;
        }

        .gridview tr:hover td {
            background: #e2e8f0 !important;
        }

        .btn-cancel {
            background: #ef4444;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            color: white;
        }

        .btn-cancel:hover {
            background: #dc2626;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <div class="main-card p-3 mx-auto" style="max-width: 900px;">
                <div class="header-bar">🚗 My Rides</div>

                <asp:Label ID="lblMessage" runat="server" CssClass="text-warning fw-semibold mt-3 mb-2 d-block"></asp:Label>

                <div class="table-responsive">
                    <asp:GridView
                        ID="GridView1"
                        runat="server"
                        AutoGenerateColumns="False"
                        CssClass="table gridview"
                        DataKeyNames="ID"
                        OnRowCommand="GridView1_RowCommand"
                        EmptyDataText="No rides found. Book a ride to see it here.">
                        <Columns>
                            <asp:BoundField DataField="Pick" HeaderText="Pickup" />
                            <asp:BoundField DataField="Dropp" HeaderText="Drop" />
                            <asp:BoundField DataField="Carss" HeaderText="Car Type" />
                            <asp:BoundField DataField="Distancess" HeaderText="Distance (km)" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="Fairs" HeaderText="Fare (₹)" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="Statuss" HeaderText="Status" />
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:Button
                                        ID="btnCancel"
                                        runat="server"
                                        Text="Cancel Ride"
                                        CssClass="btn btn-danger btn-sm"
                                        CommandName="CancelRide"
                                        CommandArgument='<%# Eval("ID") %>'
                                        Enabled='<%# Eval("Statuss").ToString() != "Cancelled" %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <div class="text-center mt-3 mb-2">
                    <asp:Button ID="btnBack" runat="server" Text="⬅ Back to Booking" CssClass="btn btn-light" PostBackUrl="UBER.aspx" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
