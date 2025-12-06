<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="OLA.Settings" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Account Settings</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: #0d0d0d;
            color: #fff;
            font-family: 'Segoe UI', sans-serif;
        }

        .card-custom {
            background: #1a1a1a;
            border-radius: 15px;
            border: 1px solid #333;
            box-shadow: 0 0 20px rgba(0, 136, 255, 0.3);
            padding: 30px;
        }

        .form-control {
            background: #111;
            border: 1px solid #333;
            color: #fff;
        }

        .form-control:focus {
            border-color: #007bff;
            box-shadow: 0 0 8px #007bff;
            background-color: #111;
            color: #fff;
        }

        label {
            font-weight: 500;
        }

        .btn-custom {
            background: linear-gradient(90deg, #0066ff, #0099ff);
            border: none;
            padding: 12px;
            font-size: 17px;
            border-radius: 8px;
            color: #fff;
            font-weight: bold;
            transition: 0.3s ease;
        }

        .btn-custom:hover {
            background: linear-gradient(90deg, #0052cc, #0088dd);
            transform: scale(1.02);
        }

        .title-glow {
            text-shadow: 0 0 10px #0099ff;
        }
    </style>
</head>

<body>

    <form id="form1" runat="server" class="container d-flex justify-content-center mt-5">

        <div class="card-custom col-12 col-md-6 col-lg-5">

            <h3 class="text-center mb-4 title-glow">⚙ Account Settings</h3>

            <div class="mb-3">
                <label class="form-label">Username</label>
                <asp:TextBox ID="txtUsername" CssClass="form-control" runat="server" placeholder="Enter new username"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" CssClass="form-control" runat="server" placeholder="Enter new email"></asp:TextBox>
            </div>

            <asp:Button ID="btnUpdate" CssClass="btn-custom w-100" runat="server"
                Text="Update Account" OnClick="btnUpdate_Click" />

            <asp:Label ID="lblMsg" runat="server"
                CssClass="text-success mt-3 d-block text-center fs-5"></asp:Label>

        </div>

    </form>

</body>
</html>
