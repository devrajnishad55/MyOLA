<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Confirms.aspx.cs" Inherits="OLA.Confirms" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Ride Confirmation</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        body {
            background-color: black;
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 15px;
        }

        .confirm-card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
            width: 100%;
            max-width: 420px;
            overflow: hidden;
        }

        .card-header {
            background-color: #198754;
            color: white;
            padding: 25px 20px;
            text-align: center;
        }

        .card-header i {
            font-size: 2.2rem;
        }

        .card-header h4 {
            font-weight: 600;
            margin-top: 10px;
        }

        .ride-info {
            padding: 25px 25px 10px;
        }

        .ride-info p {
            margin-bottom: 10px;
            font-size: 0.95rem;
            color: #333;
        }

        .ride-info strong {
            color: #111;
        }

        .btn-section {
            padding: 20px 25px 25px;
        }

        .btn-custom {
            border-radius: 8px;
            font-weight: 500;
            padding: 10px;
        }

        .btn-custom:hover {
            opacity: 0.9;
        }

        @media (max-width: 576px) {
            .confirm-card {
                max-width: 95%;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="confirm-card">
            <div class="card-header">
                <i class="bi bi-check-circle-fill"></i>
                <h4>Ride Confirmed</h4>
                <small class="text-light">Your booking has been successfully processed</small>
            </div>

            <div class="ride-info">
                <p><strong>Pickup:</strong> <asp:Label ID="Picks" runat="server" Text="--"></asp:Label></p>
                <p><strong>Drop:</strong> <asp:Label ID="Drops" runat="server" Text="--"></asp:Label></p>
                <p><strong>Car Type:</strong> <asp:Label ID="Cars" runat="server" Text="--"></asp:Label></p>
                <p><strong>Distance:</strong> <asp:Label ID="Distances" runat="server" Text="--"></asp:Label> km</p>
                <hr>
                <p class="fs-5 mb-0"><strong>Total Fare:</strong> ₹<asp:Label ID="Fares" runat="server" Text="--"></asp:Label></p>
            </div>

            <div class="btn-section d-grid gap-2">
                <asp:Button ID="Button1" runat="server" CssClass="btn btn-success btn-custom" 
                    Text="Book Another Ride" PostBackUrl="Ride.aspx" OnClick="Button1_Click" />
                <asp:Button ID="btnViewRides" runat="server" Text="View All Rides" 
                    CssClass="btn btn-outline-dark btn-custom" PostBackUrl="ViewRides.aspx" OnClick="btnViewRides_Click" />
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>

