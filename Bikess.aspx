<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bikess.aspx.cs" Inherits="OLA.Bikess" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Book Ride</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Outlined" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #000000, #1a1a1a);
            color: #fff;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', sans-serif;
            padding-bottom: 80px; /* Footer ke liye jagah */
        }

        .ride-card {
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(8px);
            border-radius: 20px;
            padding: 30px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
            animation: slideUp 0.6s ease-in-out;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .ride-card h3 {
            font-weight: 700;
            color: #00ff84;
        }

        .form-control, .form-select {
            background-color: #111;
            border: 1px solid #00ff84;
            color: #fff;
        }

        .form-control:focus, .form-select:focus {
            border-color: #00ffaa;
            box-shadow: 0 0 6px #00ffaa;
        }

        .btn-custom {
            background-color: #00ff84;
            border: none;
            color: #000;
            font-weight: 600;
            transition: all 0.3s ease-in-out;
        }

        .btn-custom:hover {
            background-color: #00ffaa;
            transform: scale(1.03);
        }

        #lblFare {
            display: block;
            margin-top: 15px;
            font-size: 1.1rem;
            font-weight: 500;
            text-align: center;
        }

        /* FOOTER */
        .bottom-nav {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(10px);
            display: flex;
            justify-content: space-around;
            padding: 10px 0;
            border-top: 1px solid #00ff84;
            z-index: 9999;
        }

        .bottom-nav div {
            text-align: center;
            color: #fff;
            font-size: 0.85rem;
            cursor: pointer;
        }

        .bottom-nav i {
            font-size: 22px;
            display: block;
            margin-bottom: 2px;
        }

        .bottom-nav .active {
            color: #00ff84;
            font-weight: 600;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server" class="w-100">

        <div class="ride-card text-light mx-auto">
            <h3 class="text-center mb-4">🏍 Book Bike Ride</h3>

            <div class="mb-3">
                <label>Pickup Location</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter pickup location"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label>Drop Location</label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Enter drop location"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label>Distance (in km)</label>
                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" placeholder="Enter distance"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label>Bike Type</label>
                <asp:DropDownList ID="ddlCarType" runat="server" CssClass="form-select">
                    <asp:ListItem>Select Bike</asp:ListItem>
                    <asp:ListItem>Hero Honda</asp:ListItem>
                    <asp:ListItem>Pulser</asp:ListItem>
                    <asp:ListItem>R15</asp:ListItem>
                </asp:DropDownList>
            </div>

            <asp:Button ID="Button1" runat="server" Text="Calculate & Book Ride"
                CssClass="btn btn-custom w-100 mt-3" OnClick="Button1_Click" />

            <asp:Label ID="lblFare" runat="server" CssClass="text-success" />
        </div>

        <asp:Label ID="Label1" runat="server" CssClass="text-success" />

    </form>


    <div class="bottom-nav">
        <div onclick="window.location.href='UBER.aspx'">
            <i class="material-icons-outlined">home</i>
            <div>Home</div>
        </div>

        <div onclick="window.location.href='UBER.aspx'">
            <i class="material-icons-outlined">room_service</i>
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

</body>
</html>
