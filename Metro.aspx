<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Metro.aspx.cs" Inherits="OLA.Metro" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Buy Metro Ticket</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />

  <style>
    :root{ --accent:#10b981; --muted:#94a3b8; }
    body{ background: linear-gradient(180deg,#020617 0%, #051028 100%); color:#e6eef6; font-family:Poppins,Arial; padding:18px; }
    .card-app{ max-width:980px; margin:18px auto; background:linear-gradient(180deg, rgba(255,255,255,0.02), rgba(255,255,255,0.01)); border-radius:12px; border:1px solid rgba(255,255,255,0.03); }
    .hero{ display:flex; gap:20px; padding:18px; align-items:flex-start; }
    .left{ flex:1; padding:8px; }
    .right{ width:320px; padding:8px; border-left:1px solid rgba(255,255,255,0.03); }
    .title{ display:flex; gap:10px; align-items:center; font-weight:700; color:#fff; font-size:1.2rem; }
    .subtitle{ color:var(--muted); margin-top:6px; }
    .form-card{ margin-top:14px; background:transparent; padding:12px; }
    .field-label{ color:var(--muted); font-weight:600; font-size:0.85rem; margin-bottom:6px; display:block; }
    .input-dark{ width:100%; padding:10px 12px; border-radius:10px; background:rgba(255,255,255,0.02); border:1px solid rgba(255,255,255,0.03); color:#e6eef6; }
    .input-dark:focus{ outline:none; box-shadow:0 0 0 6px rgba(16,185,129,0.06); border-color:rgba(16,185,129,0.8); }
    .chip{ display:inline-flex; align-items:center; justify-content:center; padding:6px 10px; border-radius:999px; background:rgba(255,255,255,0.02); color:var(--muted); cursor:pointer; }
    .buy-btn{ background:linear-gradient(90deg,var(--accent),#06b6d4); color:#04201a; font-weight:700; border-radius:999px; padding:10px 18px; border:none; }
    .muted-box{ background:rgba(255,255,255,0.02); padding:10px; border-radius:10px; border:1px solid rgba(255,255,255,0.03); color:var(--muted); }
    .promo-img{ width:90px; height:60px; border-radius:8px; overflow:hidden; background:#08131b; }
    .icon-box{ width:40px;height:40px;border-radius:10px;background:rgba(255,255,255,0.02);display:inline-flex;align-items:center;justify-content:center;color:var(--muted); }

    @media (max-width:880px){ .hero{ flex-direction:column; } .right{ width:100%; border-left:none; border-top:1px solid rgba(255,255,255,0.03); padding-top:14px; } }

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
  <form id="form1" runat="server">
    <div class="card-app">
      <div class="hero">
        <!-- LEFT SIDE -->
        <div class="left">
          <div class="title"><i class="bi bi-subway" style="color:var(--accent)"></i> Buy metro ticket</div>
          <div class="subtitle">Save 10%, up to ₹10! Fast booking, safe checkout.</div>

          <div class="form-card">
            <div class="d-flex gap-3 flex-wrap">
              <div style="flex:1 1 220px">
                <label class="field-label">City</label>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="input-dark">
                  <asp:ListItem>Mumbai</asp:ListItem>
                  <asp:ListItem>Delhi</asp:ListItem>
                  <asp:ListItem>Bengaluru</asp:ListItem>
                </asp:DropDownList>
              </div>

              <div style="width:140px">
                <label class="field-label">Passengers</label>
                <div class="d-flex align-items-center">
                  <button type="button" id="btnMinus" class="chip" onclick="changeCount(-1)">−</button>
                  <asp:Label ID="lblCount" runat="server" CssClass="mx-2" style="min-width:34px;text-align:center;display:inline-block">1</asp:Label>
                  <button type="button" id="btnPlus" class="chip" onclick="changeCount(1)">+</button>
                </div>
                <asp:HiddenField ID="hfPassengers" runat="server" Value="1" />
              </div>
            </div>

            <div style="margin-top:12px">
              <label class="field-label">Where from?</label>
              <div class="d-flex gap-2 align-items-center">
                <div class="icon-box"><i class="bi bi-geo-alt-fill"></i></div>
                <asp:TextBox ID="Textbox1" runat="server" CssClass="input-dark" placeholder="Station, landmark, or address"></asp:TextBox>
              </div>
            </div>

            <div style="margin-top:12px">
              <label class="field-label">Where to?</label>
              <div class="d-flex gap-2 align-items-center">
                <div class="icon-box"><i class="bi bi-geo-alt"></i></div>
                <asp:TextBox ID="Textbox2" runat="server" CssClass="input-dark" placeholder="Destination station or address"></asp:TextBox>
              </div>
            </div>

            <div class="d-flex gap-2" style="margin-top:12px">
              <div style="flex:1">
                <label class="field-label">Travel date</label>
                <asp:TextBox ID="Dates" runat="server" CssClass="input-dark" TextMode="Date"></asp:TextBox>
              </div>
              <div style="width:140px">
                <label class="field-label">Time</label>
                <asp:TextBox ID="Times" runat="server" CssClass="input-dark" TextMode="Time"></asp:TextBox>
              </div>
            </div>

            <div class="d-flex align-items-center justify-content-between" style="margin-top:16px">
              <div class="small text-muted">Estimated fare</div>
              <div id="estimate" style="font-weight:800;color:var(--accent)">—</div>
            </div>

            <div class="d-flex gap-2" style="margin-top:14px">
              <button id="btnPreview" type="button" class="buy-btn" onclick="showPreview()"> <i class="bi bi-cart-plus-fill"></i>&nbsp; Buy metro ticket</button>
              <button id="btnLater" type="button" class="chip">Later</button>
            </div>
          </div>

          <div style="margin-top:14px" class="muted-box">
            <div class="d-flex align-items-center justify-content-between">
              <div style="flex:1">
                <div style="display:flex;gap:8px;align-items:center">
                  <div class="badge" style="background:rgba(16,185,129,0.12);color:var(--accent);padding:6px 8px;border-radius:8px;font-weight:700">Save 30%</div>
                  <div style="font-weight:700">Book Metro tickets and save on local rides</div>
                </div>
                <div class="small text-muted" style="margin-top:8px">Get combos with bike rides to/from station. Limited time offer.</div>
              </div>
              <div class="promo-img">
                <img src="images/slide2.jpg" alt="promo" style="width:100%;height:100%;object-fit:cover" />
              </div>
            </div>
          </div>
        </div>

        <div class="right">
          <div class="title" style="font-size:1rem">Quick summary</div>
          <div class="muted-box" style="margin-top:10px">
            <div class="d-flex justify-content-between"><div class="small text-muted">From</div><div id="sumFrom">—</div></div><hr style="border-top:1px dashed rgba(255,255,255,0.03);margin:8px 0" />
            <div class="d-flex justify-content-between"><div class="small text-muted">To</div><div id="sumTo">—</div></div><hr style="border-top:1px dashed rgba(255,255,255,0.03);margin:8px 0" />
            <div class="d-flex justify-content-between"><div class="small text-muted">Passengers</div><asp:Label ID="lblSumPass" runat="server" Text="1" /></div><hr style="border-top:1px dashed rgba(255,255,255,0.03);margin:8px 0" />
            <div class="d-flex justify-content-between"><div class="small text-muted">Estimated Fare</div><div id="sumFare">—</div></div>
          </div>

          <div style="margin-top:12px">
            <button type="button" class="chip" onclick="alert('How it works: pick stations, preview ticket, then confirm to save.');"><i class="bi bi-info-circle"></i> How it works?</button>
          </div>
        </div>
      </div>
    </div>

    <div class="modal fade" id="previewModal" tabindex="-1" aria-hidden="true">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="background:#07101a;color:#e6eef6;border-radius:12px;border:1px solid rgba(255,255,255,0.04)">
          <div class="modal-header border-0">
            <h5 class="modal-title"><i class="bi bi-check-circle-fill" style="color:var(--accent)"></i> Confirm booking</h5>
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body">
            <p class="small text-muted">Please confirm your trip details</p>
            <ul>
              <li><strong>From:</strong> <span id="modalFrom">—</span></li>
              <li><strong>To:</strong> <span id="modalTo">—</span></li>
              <li><strong>Passengers:</strong> <asp:Label ID="lblModalPass" runat="server" Text="1" /></li>
              <li><strong>Fare:</strong> ₹<asp:Label ID="lblModalFare" runat="server" Text="0" /></li>
            </ul>
          </div>
          <div class="modal-footer border-0">
            <button type="button" class="btn btn-outline-light" data-bs-dismiss="modal">Edit</button>
            <asp:Button ID="btnConfirm" runat="server" CssClass="btn" Text="Confirm & Save" OnClick="btnConfirm_Click" />
          </div>
        </div>
      </div>
    </div>

    <div class="bottom-nav">
        <div onclick="window.location.href='Metro.aspx'" class="active">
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

        <div onclick="window.location.href='Account.aspx'">
            <i class="bi bi-person-circle"></i>
            <div>Account</div>
        </div>
    </div>

  </form>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <script>
      (function () {
          const hfPassengers = document.getElementById('<%= hfPassengers.ClientID %>');
          const lblCount = document.getElementById('<%= lblCount.ClientID %>');
          const estimate = document.getElementById('estimate');
          const ddlCity = document.getElementById('<%= DropDownList1.ClientID %>');
          const txtFrom = document.getElementById('<%= Textbox1.ClientID %>');
          const txtTo = document.getElementById('<%= Textbox2.ClientID %>');
          const lblSumPass = document.getElementById('<%= lblSumPass.ClientID %>');
          const lblModalPass = document.getElementById('<%= lblModalPass.ClientID %>');
          const lblModalFare = document.getElementById('<%= lblModalFare.ClientID %>');
          const sumFrom = document.getElementById('sumFrom');
          const sumTo = document.getElementById('sumTo');
          const sumFare = document.getElementById('sumFare');

          function getPassengers() { return Math.max(1, parseInt(hfPassengers.value || '1', 10)); }
          window.changeCount = function (delta) {
              let v = getPassengers() + delta;
              if (v < 1) v = 1;
              if (v > 10) v = 10;
              hfPassengers.value = v;
              lblCount.innerText = v;
              lblSumPass.innerText = v;
              lblModalPass.innerText = v;
              recalc();
          };

          function recalc() {
              const base = { 'Mumbai': 10, 'Delhi': 12, 'Bengaluru': 11 }[ddlCity.value] || 10;
              const pseudoDist = Math.max(1, Math.round(((txtFrom.value.length + txtTo.value.length) || 8) / 6));
              const fare = base * pseudoDist * getPassengers();
              estimate.innerText = '₹' + fare;
              sumFare.innerText = '₹' + fare;
              lblModalFare.innerText = fare;
          }

          window.showPreview = function () {
              if (!txtFrom.value.trim() || !txtTo.value.trim()) {
                  if (!txtFrom.value.trim()) txtFrom.style.boxShadow = '0 0 0 6px rgba(255,0,0,0.06)'; else txtFrom.style.boxShadow = 'none';
                  if (!txtTo.value.trim()) txtTo.style.boxShadow = '0 0 0 6px rgba(255,0,0,0.06)'; else txtTo.style.boxShadow = 'none';
                  return;
              }
              sumFrom.innerText = txtFrom.value;
              sumTo.innerText = txtTo.value;
              document.getElementById('modalFrom').innerText = txtFrom.value;
              document.getElementById('modalTo').innerText = txtTo.value;
              lblModalPass.innerText = getPassengers();
              recalc();
              const mdl = new bootstrap.Modal(document.getElementById('previewModal'));
              mdl.show();
          };

          [ddlCity, txtFrom, txtTo].forEach(el => el.addEventListener('input', recalc));
          recalc();
      })();
  </script>
</body>
</html>
