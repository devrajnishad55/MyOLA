<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Main.aspx.cs" Inherits="OLA.Main" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Welcome | OLA Booking System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            color: #fff;
            margin: 0;
            overflow-x: hidden;
            background-color: #000;
        }

        .navbar {
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(6px);
        }

        .navbar-brand {
            font-weight: 700;
            color: #00e676 !important;
            animation: fadeDown 1s ease;
        }

        .hero-section {
            position: relative;
            background: url('https://images.unsplash.com/photo-1502877338535-766e1452684a?auto=format&fit=crop&w=1400&q=80') no-repeat center/cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .overlay {
            position: absolute;
            inset: 0;
            background: rgba(0, 0, 0, 0.6);
        }

        .hero-content {
            position: relative;
            z-index: 1;
            max-width: 700px;
            padding: 20px;
            animation: fadeUp 1.5s ease;
        }

        .hero-content h1 {
            font-size: 3rem;
            font-weight: 700;
            animation: fade 2s ease;
        }

        .hero-content p {
            font-size: 1.1rem;
            margin-top: 15px;
            animation: fade 2.5s ease;
        }

        .btn-custom {
            background-color: #00e676;
            color: #000;
            border-radius: 50px;
            padding: 10px 30px;
            font-weight: 600;
            margin: 10px;
            transition: all 0.3s;
            animation: fadeUp 2s ease;
        }

        .btn-custom:hover {
            color: #000;
            background-color: #fff;
            box-shadow: 0 0 15px #00e676;
            transform: translateY(-3px);
        }

        .form-section {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0,0,0,0.2);
            padding: 30px;
            max-width: 450px;
            margin: 60px auto;
            animation: fadeUp 1.5s ease;
        }

        .form-section h3 {
            color: #000;
            font-weight: 700;
            margin-bottom: 20px;
        }

        footer {
            text-align: center;
            padding: 20px;
            background: #000;
            color: #aaa;
            animation: fade 2s ease;
        }

        @keyframes fade { from{opacity:0;} to{opacity:1;} }
        @keyframes fadeUp { from{opacity:0;transform:translateY(40px);} to{opacity:1;transform:translateY(0);} }
        @keyframes fadeDown { from{opacity:0;transform:translateY(-40px);} to{opacity:1;transform:translateY(0);} }

        @media(max-width:768px){
            .hero-content h1 { font-size: 2rem; }
            .form-section { width: 90%; margin: 40px auto; }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
            <div class="container">
                <a class="navbar-brand" href="#">OLA Booking</a>
            </div>
        </nav>

        <section class="hero-section">
            <div class="overlay"></div>
            <div class="hero-content">
                <h1>Fast & Easy Way To Book Your Ride</h1>
                <p>Book your car in seconds with OLA — Reliable, Affordable, and Convenient.</p>
                <button type="button" class="btn btn-custom" id="loginBtn">Login</button>
                <button type="button" class="btn btn-custom" id="registerBtn">Register</button>
            </div>
        </section>

        <section id="loginSection" class="form-section d-none">
            <h3 class="text-center">Login</h3>
            <div class="mb-3">
                <label for="TextBox1" class="form-label">Username or Email</label>
                <asp:TextBox CssClass="form-control" ID="TextBox1" placeholder="Enter your username or email" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="TextBox2" class="form-label">Password</label>
                <asp:TextBox CssClass="form-control" TextMode="Password" ID="TextBox2" placeholder="Enter your password" runat="server"></asp:TextBox>
            </div>
            <asp:Button CssClass="btn btn-dark w-100" ID="Button1" runat="server" Text="Login" OnClick="Button1_Click" />
            <asp:Label ID="Label1" runat="server" ForeColor="Red" CssClass="d-block mt-2 text-center" Text="Label"></asp:Label>
        </section>

        <section id="registerSection" class="form-section d-none">
            <h3 class="text-center">Register</h3>
            <div class="mb-3">
                <label for="TextBox3" class="form-label">Username</label>
                <asp:TextBox CssClass="form-control" ID="TextBox3" placeholder="Enter username" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="TextBox4" class="form-label">Email</label>
                <asp:TextBox CssClass="form-control" TextMode="Email" ID="TextBox4" placeholder="Enter email" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="TextBox5" class="form-label">Password</label>
                <asp:TextBox CssClass="form-control" TextMode="Password" ID="TextBox5" placeholder="Enter password" runat="server"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label for="TextBox6" class="form-label">Confirm Password</label>
                <asp:TextBox CssClass="form-control" TextMode="Password" ID="TextBox6" placeholder="Re-enter password" runat="server"></asp:TextBox>
               
            </div>
            <asp:Button CssClass="btn btn-dark w-100" ID="Button2" runat="server" Text="Register" OnClick="Button2_Click" />
        </section>

        <footer>© 2025 OLA Booking System | All Rights Reserved</footer>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        const loginBtn = document.getElementById('loginBtn');
        const registerBtn = document.getElementById('registerBtn');
        const loginSection = document.getElementById('loginSection');
        const registerSection = document.getElementById('registerSection');

        loginBtn.addEventListener('click', () => {
            loginSection.classList.remove('d-none');
            registerSection.classList.add('d-none');
            window.scrollTo({ top: loginSection.offsetTop, behavior: 'smooth' });
        });

        registerBtn.addEventListener('click', () => {
            registerSection.classList.remove('d-none');
            loginSection.classList.add('d-none');
            window.scrollTo({ top: registerSection.offsetTop, behavior: 'smooth' });
        });
    </script>
</body>
</html>