<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Intercity.aspx.cs" Inherits="OLA.Intercity" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Intercity Rides</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />


    <style>
        body { 
            background: linear-gradient(180deg,#020617 0%, #051028 100%);
            color: #e6eef6; 
            font-family: Poppins, Arial; 
            padding-bottom: 70px;
        }

        .ride-card {
            background: #1c1c1c; 
            border-radius: 12px; 
            padding: 15px; 
            margin-bottom: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.5);
            color: #fff;
        }

        .ride-img { 
            width:100%; 
            height:120px; 
            object-fit:cover; 
            border-radius:10px; 
        }

        .btn-book { 
            background: #ff9900; 
            color: black; 
            font-weight:bold; 
            border-radius:8px;
        }

        .btn-book:hover {
            background: #ffaa22;
        }

        .btn-cancel { 
            background:#d9534f; 
            color:white; 
            border-radius:8px;
        }

        /* Bottom Navigation */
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
            z-index: 1000;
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

        .form-control {
            background: rgba(255,255,255,0.02);
            border: 1px solid rgba(255,255,255,0.05);
            color: #e6eef6;
        }

        .form-control::placeholder {
            color: #94a3b8;
        }

    </style>

    <script>
        function openBookingModal(rideId) {
            document.getElementById('<%= hfSelectedRideId.ClientID %>').value = rideId;
            var modal = new bootstrap.Modal(document.getElementById('bookingModal'));
            modal.show();
        }
    </script>
</head>

<body>
<form id="form1" runat="server" class="container mt-4">

    <div class="p-3 bg-dark rounded shadow mb-4">
        <h4>Search Rides</h4>
        <div class="row mt-2">
            <div class="col-md-4">
                <asp:TextBox ID="txtPickup" runat="server" CssClass="form-control" Placeholder="Pickup"></asp:TextBox>
            </div>

            <div class="col-md-4">
                <asp:TextBox ID="txtDestination" runat="server" CssClass="form-control" Placeholder="Destination"></asp:TextBox>
            </div>

            <div class="col-md-2">
                <asp:Button ID="BtnBook" runat="server" Text="Search" CssClass="btn btn-primary w-100" OnClick="BtnBook_Click" />
            </div>

            <div class="col-md-2">
                <asp:Button ID="BtnRefresh" runat="server" Text="Reset" CssClass="btn btn-secondary w-100" OnClick="BtnRefresh_Click" />
            </div>
        </div>

        <asp:Label ID="lblFeedback" runat="server" CssClass="mt-2 fw-bold d-block"></asp:Label>
    </div>

    <asp:Repeater ID="rptRides" runat="server" OnItemDataBound="rptRides_ItemDataBound">
        <ItemTemplate>
            <div class="ride-card">
                <div class="row">

                    <div class="col-md-3">
                        <img src='<%# Eval("ImageUrl") %>' class="ride-img" />
                    </div>

                    <div class="col-md-6">
                        <h5 class="fw-bold"><%# Eval("Place") %></h5>
                        <p><b>Distance:</b> <%# Eval("DistanceKm") %> km</p>
                        <p><b>Fare:</b> ₹ <%# Eval("BaseFare") %></p>
                        <p><b>Seats:</b> <%# Eval("SeatsAvailable") %></p>
                        <p><b>Departure:</b> <%# Eval("DepartureDate", "{0:dd MMM yyyy hh:mm tt}") %></p>

                        <asp:Literal ID="litBookStatus" runat="server"></asp:Literal>
                    </div>

                    <div class="col-md-3 text-end">

                        <button type="button" class="btn btn-book w-100 mb-2"
                                onclick="openBookingModal('<%# Eval("RideID") %>')">
                            Book
                        </button>

                        <asp:Button ID="btnCancel"
                                    runat="server"
                                    Text="Cancel Ride"
                                    CssClass="btn btn-cancel w-100"
                                    CommandArgument='<%# Eval("RideID") %>'
                                    OnClick="BtnCancel_Click" />

                    </div>

                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <asp:HiddenField ID="hfSelectedRideId" runat="server" />

    <div class="modal fade" id="bookingModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="background:#07101a;color:#e6eef6;border-radius:12px;border:1px solid rgba(255,255,255,0.04)">

                <div class="modal-header border-0">
                    <h5 class="modal-title"><i class="bi bi-check-circle-fill" style="color:#10b981"></i> Confirm Booking</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <p>Are you sure you want to book this ride?</p>
                </div>

                <div class="modal-footer border-0">
                    <button class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <asp:Button ID="BtnConfirmServer" runat="server"
                                Text="Confirm Booking"
                                CssClass="btn btn-success"
                                OnClick="BtnConfirmServer_Click" />
                </div>

            </div>
        </div>
    </div>

<div class="bottom-nav">
    <div onclick="window.location.href='UBER.aspx'">
        <i class="bi bi-house-door-fill"></i>
        <div>Home</div>
    </div>

    <div onclick="window.location.href='UBER.aspx'">
        <i class="bi bi-list-task"></i>
        <div>Services</div>
    </div>

    <div onclick="window.location.href='ViewRides.aspx'">
        <i class="bi bi-clock-history"></i>
        <div>Activity</div>
    </div>

    <div class="active" onclick="window.location.href='Account.aspx'">
        <i class="bi bi-person-circle"></i>
        <div>Account</div>
    </div>
</div>


</form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
