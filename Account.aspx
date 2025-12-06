<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Account.aspx.cs" Inherits="OLA.Account" %>


<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Account | OLA</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Outlined" rel="stylesheet">

    <style>
        body {
            background: #111;
            color: #fff;
            font-family: 'Poppins', sans-serif;
        }

        .profile-header {
            padding: 30px 20px;
            background: #000;
            border-bottom: 1px solid #333;
        }

        .profile-pic {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            background: #444;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .profile-pic i {
            font-size: 45px;
            color: #ccc;
        }

        .menu-box {
            background: #1b1b1b;
            padding: 18px;
            border-radius: 12px;
            margin-bottom: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: 0.3s;
        }

        .menu-box:hover {
            background: #222;
            cursor: pointer;
        }

        .menu-left {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .menu-icon {
            font-size: 26px;
            color: #00e676;
        }

        .bottom-nav {
            position: fixed;
            bottom: 0;
            width: 100%;
            background: #000;
            padding: 10px 0;
            display: flex;
            justify-content: space-around;
            border-top: 1px solid #333;
        }

        .bottom-nav div {
            text-align: center;
            color: #888;
        }

        .bottom-nav .active {
            color: #00e676;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="profile-header d-flex align-items-center gap-3">
        <div class="profile-pic">
            <i class="material-icons-outlined">person</i>
        </div>
        <div>
            <h3 class="m-0"><asp:Label ID="lblName" runat="server" Text="User Name"></asp:Label></h3>
            <span class="text-success">★ 5.0</span>
        </div>
    </div>

    <div class="container mt-3">

        <div class="menu-box">
            <div class="menu-left">
                <i class="material-icons-outlined menu-icon">card_giftcard</i>
                <span>Promos & Offers</span>
            </div>
            <i class="material-icons-outlined">chevron_right</i>
        </div>

        <div class="menu-box">
            <div class="menu-left">
                <i class="material-icons-outlined menu-icon">account_balance_wallet</i>
                <span>Wallet Balance</span>
            </div>
            <span class="text-success">₹0.00</span>
        </div>

        <div class="menu-box">
            <div class="menu-left">
                <i class="material-icons-outlined menu-icon">health_and_safety</i>
                <span>Rider Insurance</span>
            </div>
            <i class="material-icons-outlined">chevron_right</i>
        </div>

        <div class="menu-box" onclick="window.location.href='https://help.uber.com/lite/riders/section/help-with-a-trip?nodeId=595d429d-21e4-4c75-b422-72affa33c5c8'" style="cursor:pointer;">
            <div class="menu-left">
                <i class="material-icons-outlined menu-icon">help_outline</i>
                <span>Help & Support</span>
            </div>
            <i class="material-icons-outlined">chevron_right</i>
        </div>

        <div class="menu-box" onclick="window.location.href='Settings.aspx'" style="cursor:pointer";>
            <div class="menu-left">
                <i class="material-icons-outlined menu-icon">settings</i>
                <span>Settings</span>
            </div>
            <i class="material-icons-outlined">chevron_right</i>
        </div>

    </div>

    <div class="bottom-nav">
        <div onclick="window.location.href='UBER.aspx'" style="cursor:pointer;">
            <i class="material-icons-outlined">home</i>
            <div>Home</div>
        </div>

        <div onclick="window.location.href='UBER.aspx'" style="cursor:pointer;">
            <i class="material-icons-outlined">apps</i>
            <div>Services</div>
        </div>

        <div onclick="window.location.href='ViewRides.aspx'" style="cursor:pointer;">
            <i class="material-icons-outlined">history</i>
            <div>Activity</div>
        </div>

        <div class="active">
            <i class="material-icons-outlined">person</i>
            <div>Account</div>
        </div>
    </div>

</form>
</body>
</html>
