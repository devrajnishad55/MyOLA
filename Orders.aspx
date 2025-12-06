<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="OLA.Orders" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Courier</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Outlined" rel="stylesheet">

    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />

    <style>
        body { background: #ffffff; overflow-x: hidden; }

        .left-panel {
            background: #fff;
            height: 100vh;
            padding: 20px;
            border-right: 1px solid #ddd;
        }

        .map-container {
            width: 100%;
            height: calc(100vh - 70px); 
        }

        .input-box {
            background: #f8f9fa;
            padding: 12px;
            border-radius: 10px;
            border: 1px solid #ddd;
        }

        .search-btn {
            width: 100%;
            background: black;
            color: white;
            padding: 12px;
            border-radius: 10px;
            border: none;
            margin-top: 10px;
        }

        .bottom-nav {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background: #000;           
            display: flex;
            justify-content: space-around;
            padding: 10px 0;
            border-top: 2px solid #00ff84;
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
        }

        .bottom-nav .active {
            color: #00ff84;
            font-weight: 600;
        }

        @media(max-width: 768px) {
            .left-panel { height: auto; border-right: none; }
            .map-container { height: 350px; }
        }
    </style>
</head>

<body>

<form runat="server">
    <div class="row g-0">

        <div class="col-md-4 col-12 left-panel">
            
            <h3 class="mb-4"><b>Send a Courier</b></h3>

            <label class="form-label">Pick-up Location</label>
            <asp:TextBox ID="txtPickup" runat="server" CssClass="form-control input-box"></asp:TextBox>

            <label class="form-label mt-3">Drop-off Location</label>
            <asp:TextBox ID="txtDrop" runat="server" CssClass="form-control input-box"></asp:TextBox>

            <label class="form-label mt-3">Package Details</label>
            <asp:TextBox ID="txtDetails" runat="server" CssClass="form-control input-box"></asp:TextBox>

            <asp:Button ID="btnSearch" runat="server" Text="Search Courier"
                CssClass="search-btn" OnClick="btnSearch_Click" />

            <div class="mt-4">
                <h5><b>Price :</b> <asp:Label ID="lblPrice" runat="server" Text="--"></asp:Label></h5>
                <h6><b>Distance :</b> <asp:Label ID="lblDistance" runat="server" Text="--"></asp:Label></h6>
                <h6><b>ETA :</b> <asp:Label ID="lblETA" runat="server" Text="--"></asp:Label></h6>
            </div>

        </div>

        <div class="col-md-8 col-12">
            <div id="map" class="map-container"></div>
        </div>

        <asp:Label ID="Label1" runat="server" CssClass="text-success" />

    </div>  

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

<script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>

<script>
    function initMap() {

        var mumbai = [19.0760, 72.8777];

        var map = L.map('map').setView(mumbai, 12);

        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            maxZoom: 19
        }).addTo(map);

        L.marker(mumbai).addTo(map)
            .bindPopup("Mumbai, India")
            .openPopup();
    }

    window.onload = initMap;
</script>

</body>
</html>
