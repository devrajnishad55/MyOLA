<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Seinors.aspx.cs" Inherits="OLA.Seinors" %>



<!DOCTYPE html>
<html>
<head runat="server">
    <title>Senior Ride Booking</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body { background: #000; color: white; }

        label { color: #f1f1f1; font-weight: 500; }

        .form-control {
            background: #111;
            border: 1px solid #444;
            color: white !important;
        }

        .form-control::placeholder {
            color: #888 !important;
        }

        .form-control:focus {
            background: #181818;
            color: #fff !important;
            border-color: #0d6efd;
        }

        .card {
            background: #0c0c0c;
            border: 1px solid #333;
            padding: 20px;
            border-radius: 12px;
        }

        .grid-container {
            overflow-x: auto;
        }

        .bottom-nav {
            position: fixed;
            bottom: 0;
            width: 100%;
            background: #111;
            padding: 12px 0;
            display: flex;
            justify-content: space-around;
            border-top: 1px solid #333;
        }

        .bottom-nav a {
            color: white;
            font-weight: bold;
            text-decoration: none;
        }

        .bottom-nav a:hover { color: #0d6efd; }
    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="container mt-4 mb-5">

    <h2 class="text-center mb-4">Senior Citizen Ride Booking</h2>

    <div class="card">

        <p class="text-warning fw-bold">
            Note: Only 50+ aged users can book this ride.  
            If anyone below 50 tries to book, the ride will be cancelled automatically.
        </p>

        <label>Name</label>
        <asp:TextBox ID="txtName" CssClass="form-control" placeholder="Enter your name" runat="server"></asp:TextBox>

        <label class="mt-3">Age</label>
        <asp:TextBox ID="txtAge" CssClass="form-control" placeholder="Enter age" runat="server"></asp:TextBox>

        <label class="mt-3">Pickup Location</label>
        <asp:TextBox ID="txtPickup" CssClass="form-control" placeholder="Pickup point" runat="server"></asp:TextBox>

        <label class="mt-3">Drop Location</label>
        <asp:TextBox ID="txtDrop" CssClass="form-control" placeholder="Drop point" runat="server"></asp:TextBox>

        <label class="mt-3">Distance (KM)</label>
        <asp:TextBox ID="txtKm" CssClass="form-control" placeholder="Enter KM" runat="server"></asp:TextBox>

        <label class="mt-3">Ride Date</label>
        <asp:TextBox ID="txtDate" TextMode="Date" CssClass="form-control" runat="server"></asp:TextBox>

        <asp:Button ID="btnBook" runat="server" Text="Book Ride" CssClass="btn btn-primary mt-3 w-100" OnClick="btnBook_Click" />

        <asp:Label ID="lblMessage" runat="server" CssClass="mt-3 fw-bold d-block"></asp:Label>
    </div>

    <h4 class="mt-4">Your Rides</h4>

    <div class="grid-container">
        <asp:GridView ID="gvRides" runat="server" AutoGenerateColumns="False" CssClass="table table-dark table-striped mt-3"
            DataKeyNames="RideID" OnRowCommand="gvRides_RowCommand">

            <Columns>
                <asp:BoundField DataField="RideID" HeaderText="ID" />
                <asp:BoundField DataField="Pickup" HeaderText="Pickup" />
                <asp:BoundField DataField="DropLocation" HeaderText="Drop" />
                <asp:BoundField DataField="Kilometers" HeaderText="KM" />
                <asp:BoundField DataField="RideDate" HeaderText="Date" />
                <asp:BoundField DataField="Fare" HeaderText="Fare" />
                <asp:BoundField DataField="Status" HeaderText="Status" />

                <asp:ButtonField Text="Cancel" CommandName="CancelRide"
                    ButtonType="Button" ControlStyle-CssClass="btn btn-danger btn-sm" />
            </Columns>

        </asp:GridView>
    </div>

</div>

<div class="bottom-nav">
    <a href="UBER.aspx">Home</a>
    <a href="Metro.aspx">Book Ride</a>
    <a href="Intercity.aspx">Intercity</a>
    <a href="Seinors.aspx">Senior Ride</a>
    <a href="Account.aspx">Profile</a>
</div>

</form>
</body>
</html>
