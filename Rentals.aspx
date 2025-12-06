<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Rentals.aspx.cs" Inherits="OLA.Rentals" %>

<!DOCTYPE html>
<html>
<head>
    <title>Car Rental</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Outlined" rel="stylesheet">

    <style>
        body {
            background: #0f0f0f;
            color: #fff;
            font-family: 'Segoe UI', sans-serif;
            padding-bottom: 80px; 
        }

        .card {
            background: #1c1c1c;
            border-radius: 15px;
            color: white;
            box-shadow: 0 4px 15px rgba(0,0,0,0.5);
        }

        .btn-custom {
            background: #ff9900;
            color: black;
            font-weight: bold;
            border-radius: 10px;
            transition: 0.3s;
        }
        .btn-custom:hover {
            background: #ffaa22;
            color: black;
        }

        .title {
            font-size: 32px;
            font-weight: bold;
            text-align: center;
        }

        label {
            font-weight: 500;
        }

        .bottom-nav {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            display: flex;
            justify-content: space-around;
            padding: 10px 0;
            border-top: 1px solid #00ff84;
            z-index: 1000;
        }

        .bottom-nav div {
            text-align: center;
            color: #fff;
            font-size: 0.85rem;
            cursor: pointer;
            transition: 0.3s;
        }

        .bottom-nav div:hover {
            color: #00ff84;
        }

        .bottom-nav i {
            font-size: 24px;
            display: block;
            margin-bottom: 3px;
        }

        .bottom-nav .active {
            color: #00ff84;
            font-weight: 600;
        }

        @media (max-width: 768px) {
            .title {
                font-size: 24px;
            }
            .btn-custom, .btn-success, .btn-danger {
                font-size: 14px;
                padding: 6px 10px;
            }
        }
    </style>
</head>

<body>
    <form runat="server">
        <div class="container mt-5 mb-5">

            <div class="title mb-4">🚗 Car Rental Service</div>

            <div class="card p-4 mb-4">
                <div class="row g-3">

                    <div class="col-md-4">
                        <label>Select Car</label>
                        <asp:DropDownList ID="ddlCar" CssClass="form-select" runat="server">
                            <asp:ListItem Value="Suzuki" Text="Suzuki - ₹150/hr"></asp:ListItem>
                            <asp:ListItem Value="Baleno" Text="Baleno - ₹200/hr"></asp:ListItem>
                            <asp:ListItem Value="Innova" Text="Innova - ₹350/hr"></asp:ListItem>
                            <asp:ListItem Value="Fortuner" Text="Fortuner - ₹450/hr"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-4">
                        <label>Hours</label>
                        <asp:TextBox ID="txtHours" CssClass="form-control" TextMode="Number" runat="server" Placeholder="Enter hours"></asp:TextBox>
                    </div>

                    <div class="col-md-4">
                        <label>Total Fare</label>
                        <asp:Label ID="lblFare" CssClass="form-control bg-dark text-warning p-2" runat="server" Text="₹0"></asp:Label>
                    </div>
                </div>

                <div class="mt-4 d-flex gap-3 flex-wrap">
                    <asp:Button ID="btnCalculate" runat="server" Text="Calculate Fare" CssClass="btn btn-custom" OnClick="btnCalculate_Click" />
                    <asp:Button ID="btnConfirm" runat="server" Text="Confirm Booking" CssClass="btn btn-success" OnClick="btnConfirm_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel Booking" CssClass="btn btn-danger" OnClick="btnCancel_Click" />
                </div>
            </div>

            <div class="card p-3 mb-4">
                <h4>Your Current Rental</h4>
                <asp:Label ID="lblRideInfo" runat="server" Text="No active rental." ForeColor="#ff9900"></asp:Label>
            </div>

            <asp:Label ID="Label1" runat="server" CssClass="text-success" />

        </div>

        <div class="bottom-nav">
            <div onclick="window.location.href='UBER.aspx'">
                <i class="material-icons-outlined">home</i>
                <div>Home</div>
            </div>

            <div onclick="window.location.href='UBER.aspx'">
                <i class="material-icons-outlined">directions_car</i>
                <div>Services</div>
            </div>

            <div onclick="window.location.href='ViewRides.aspx'">
                <i class="material-icons-outlined">history</i>
                <div>Activity</div>
            </div>

            <div class="active" onclick="window.location.href='Account.aspx'">
                <i class="material-icons-outlined">account_circle</i>
                <div>Account</div>
            </div>
        </div>
    </form>
</body>
</html>
