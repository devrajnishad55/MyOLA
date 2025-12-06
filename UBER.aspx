<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UBER.aspx.cs" Inherits="OLA.UBER" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Ola Booking System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />

    <style>
        body {
            background-color: #121212;
            color: white;
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .service-card {
            background-color: #1e1e1e;
            border-radius: 15px;
            padding: 15px;
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
            position: relative;
        }

        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 0 15px rgba(255,255,255,0.15);
        }

        .discount {
            position: absolute;
            background-color: #00a859;
            color: white;
            font-size: 0.8rem;
            padding: 5px 10px;
            border-radius: 20px;
            top: 10px;
            left: 10px;
        }

        .service-img {
            width: 70px;
            height: 70px;
            margin: 10px 0;
            filter: drop-shadow(0px 0px 4px rgba(255,255,255,0.1));
        }

        .bottom-nav {
            background-color: #1e1e1e;
            display: flex;
            justify-content: space-around;
            align-items: center;
            padding: 10px 0;
            border-top: 1px solid #333;
        }

        .nav-item {
            text-align: center;
            color: #bbb;
            transition: color 0.3s;
        }

        .nav-item:hover, .nav-item.active {
            color: #00a859;
        }

        .nav-item i {
            display: block;
            font-size: 22px;
        }

        .fade-in {
            animation: fadeInUp 0.8s ease;
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .ad-section {
    padding: 18px 12px;
    background: #0b0b0b;
    color: #fff;
  }

  .ad-title {
    font-weight: 600;
    font-size: 1.1rem;
    margin-bottom: 12px;
  }

  .ad-card {
    background: #121212;
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 6px 20px rgba(0,0,0,0.5);
    display: flex;
    flex-direction: column;
    height: 100%;
  }

  .ad-card .ad-img {
    width: 100%;
    height: 150px;
    object-fit: cover;
    display: block;
  }

  .ad-card .ad-body {
    padding: 12px;
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: center;
  }

  .ad-card .ad-title {
    color: #fff;
    font-size: 1rem;
    margin: 0 0 6px 0;
  }

  .ad-card .ad-sub {
    color: #bfc5c9;
    font-size: 0.88rem;
    margin: 0;
  }

  .swiper-pagination-bullet {
    background: rgba(255,255,255,0.35) !important;
  }
  .swiper-pagination-bullet-active {
    background: #0ea5e9 !important;
  }

  @media (hover: hover) and (min-width: 768px) {
    .swiper-slide:hover .ad-card { transform: translateY(-6px); transition: transform .25s ease; }
  }

  @media (max-width: 480px) {
    .ad-card .ad-img { height: 130px; }
    .ad-card .ad-title { font-size: 0.98rem; }
    .ad-card .ad-sub { font-size: 0.85rem; }
  }

  @media (min-width:1200px) {
    .ad-card .ad-img { height: 180px; }
  }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="container my-4">
            <h4 class="text-center mb-4">Choose Your Ride</h4>
            <div class="row g-3">
                <div class="col-6 col-md-3 fade-in">
                    <div class="discount">50%</div>
                    <div class="service-card" onclick="redirectTo('Ride.aspx')">
                        <img src="https://cdn-icons-png.flaticon.com/512/744/744465.png" class="service-img" alt="Ride">
                        <p>Ride</p>
                    </div>
                </div>

                <div class="col-6 col-md-3 fade-in">
                    <div class="discount">30%</div>
                    <div class="service-card" onclick="redirectTo('Bikess.aspx')">
                        <img src="https://cdn-icons-png.flaticon.com/512/2972/2972185.png" class="service-img" alt="Bike">
                        <p>Bike</p>
                    </div>
                </div>

                <div class="col-6 col-md-3 fade-in">
                    <div class="discount">50%</div>
                    <div class="service-card" onclick="redirectTo('Auto.aspx')">
                        <img src="https://cdn-icons-png.flaticon.com/512/2967/2967497.png" class="service-img" alt="Auto">
                        <p>Auto</p>
                    </div>
                </div>

                <div class="col-6 col-md-3 fade-in">
                    <div class="discount">25%</div>
                    <div class="service-card" onclick="redirectTo('Rentals.aspx')">
                        <img src="https://cdn-icons-png.flaticon.com/512/3162/3162614.png" class="service-img" alt="Rentals">
                        <p>Rentals</p>
                    </div>
                </div>

                <div class="col-6 col-md-3 fade-in">
                    <div class="service-card" onclick="redirectTo('Metro.aspx')">
                        <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" class="service-img" alt="Metro">
                        <p>Metro Tickets</p>
                    </div>
                </div>

                <div class="col-6 col-md-3 fade-in">
                    <div class="service-card" onclick="redirectTo('Intercity.aspx')">
                        <img src="https://cdn-icons-png.flaticon.com/512/214/214319.png" class="service-img" alt="Intercity">
                        <p>Intercity</p>
                    </div>
                </div>

                <div class="col-6 col-md-3 fade-in">
                    <div class="service-card" onclick="redirectTo('Orders.aspx')">
                        <img src="https://cdn-icons-png.flaticon.com/512/891/891462.png" class="service-img" alt="Orders">
                        <p>Orders</p>
                     </div>
                </div>


                <div class="col-6 col-md-3 fade-in">
                    <div class="service-card" onclick="redirectTo('Seinors.aspx')">
                        <img src="https://cdn-icons-png.flaticon.com/512/4140/4140048.png" class="service-img" alt="Teens">
                        <p>Seniors</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="bottom-nav">
            <div class="nav-item active" onclick="window.location.href='UBER.aspx'" style="cursor:pointer;">
                <i class="bi bi-house-door-fill"></i>
                <small>Home</small>
            </div>
            <div class="nav-item" onclick="window.location.href='UBER.aspx'" style="cursor:pointer;">
                <i class="bi bi-grid-1x2-fill"></i>
                <small>Services</small>
            </div>
            <div class="nav-item" onclick="window.location.href='ViewRides.aspx'" style="cursor:pointer;">
                <i class="bi bi-journal-text"></i>
                <small>Activity</small>
            </div>
            <div class="nav-item" onclick="window.location.href='Account.aspx'" style="cursor:pointer;">
                <i class="bi bi-person-fill"></i>
                <small>Account</small>
            </div>
        </div>
    </form>

    <section class="ad-section">
  <div class="container-fluid">
    <div class="d-flex align-items-center justify-content-between mb-2">
      <h3 class="ad-title mb-0">Save yourself a trip</h3>
      <small class="text-muted">Recommended</small>
    </div>

    <div class="swiper myAdSwiper">
      <div class="swiper-wrapper">

        <div class="swiper-slide">
          <div class="ad-card">
            <img class="ad-img" src="https://images.unsplash.com/photo-1600431521340-491eca880813?auto=format&fit=crop&w=1200&q=80" alt="Send items safely">
            <div class="ad-body">
              <h4 class="ad-title">Send items safely</h4>
              <p class="ad-sub">Send, track, and get notified — door-to-door pickup.</p>
            </div>
          </div>
        </div>

        <div class="swiper-slide">
          <div class="ad-card">
            <img class="ad-img" src="https://images.unsplash.com/photo-1549924231-f129b911e442?auto=format&fit=crop&w=1200&q=80" alt="Need an item back">
            <div class="ad-body">
              <h4 class="ad-title">Need an item back?</h4>
              <p class="ad-sub">Get left-behind items returned to you quickly.</p>
            </div>
          </div>
        </div>

        <div class="swiper-slide">
          <div class="ad-card">
            <img class="ad-img" src="https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1200&q=80" alt="Reserve for events">
            <div class="ad-body">
              <h4 class="ad-title">Reserve for events</h4>
              <p class="ad-sub">Book in-advance rides for parties and gatherings.</p>
            </div>
          </div>
        </div>

        <div class="swiper-slide">
          <div class="ad-card">
            <img class="ad-img" src="https://images.unsplash.com/photo-1502877338535-766e1452684a?auto=format&fit=crop&w=1200&q=80" alt="Reserve work rides">
            <div class="ad-body">
              <h4 class="ad-title">Reserve work rides</h4>
              <p class="ad-sub">Perfect for business travel and airport transfers.</p>
            </div>
          </div>
        </div>

        <div class="swiper-slide">
          <div class="ad-card">
            <img class="ad-img" src="https://images.unsplash.com/photo-1571127232688-d7f9e2ef58c3?auto=format&fit=crop&w=1200&q=80" alt="Request Go Sedan">
            <div class="ad-body">
              <h4 class="ad-title">Request Go Sedan</h4>
              <p class="ad-sub">Comfortable sedans for longer trips.</p>
            </div>
          </div>
        </div>

      </div>

      <div class="swiper-pagination mt-3"></div>
    </div>
  </div>
</section>
    <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<script>
    const myAdSwiper = new Swiper('.myAdSwiper', {
        loop: true,
        centeredSlides: false,
        spaceBetween: 14,
        grabCursor: true,
        autoplay: {
            delay: 3000,        
            disableOnInteraction: false
        },
        pagination: {
            el: '.swiper-pagination',
            clickable: true
        },
        breakpoints: {
            0: {
                slidesPerView: 1.05
            },
            480: {
                slidesPerView: 1.4
            },
            768: {
                slidesPerView: 2.2
            },
            992: {
                slidesPerView: 3.2
            },
            1200: {
                slidesPerView: 4
            }
        }
    });
</script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        function redirectTo(page) {
            window.location.href = page;
        }
    </script>
</body>
</html>

