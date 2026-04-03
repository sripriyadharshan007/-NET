<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="WebFormsApp.Checkout" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Secure Checkout
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .checkout-header-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 25px;
            border-bottom: 2px solid #333;
            padding-bottom: 15px;
        }
        
        .checkout-title {
            font-size: 28px;
            font-weight: 800;
            color: var(--text-main);
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .checkout-layout {
            display: flex;
            gap: 30px;
            align-items: flex-start;
        }

        .checkout-main {
            flex: 1;
            background-color: var(--bg-panel);
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.3);
        }

        .checkout-sidebar {
            width: 350px;
            background-color: var(--bg-panel);
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.3);
            position: sticky;
            top: 100px;
        }

        .section-title {
            font-size: 22px;
            font-weight: 800;
            color: var(--text-main);
            margin-bottom: 25px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            padding-bottom: 10px;
            text-transform: uppercase;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--text-muted);
            font-size: 14px;
            font-weight: bold;
        }

        .form-control {
            width: 100%;
            padding: 14px 15px;
            background-color: #121212;
            border: 1px solid #333;
            border-radius: 4px;
            color: var(--text-main);
            font-size: 16px;
            box-sizing: border-box;
            transition: border-color 0.2s;
        }
        
        .form-control:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 5px rgba(0, 210, 255, 0.2);
        }

        .form-row {
            display: flex;
            gap: 20px;
        }

        .btn-pay {
            width: 100%;
            background-color: #4cd137;
            color: #121212;
            border: none;
            padding: 16px;
            border-radius: 4px;
            font-weight: 900;
            font-size: 18px;
            cursor: pointer;
            transition: all 0.2s;
            margin-top: 20px;
            text-transform: uppercase;
            box-shadow: 0 4px 15px rgba(76, 209, 55, 0.2);
            letter-spacing: 1px;
        }

        .btn-pay:hover {
            background-color: #44bd32;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(76, 209, 55, 0.4);
        }

        /* Order Summary */
        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            font-size: 15px;
        }
        
        .summary-title-text {
            color: var(--text-main);
            flex: 1;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            padding-right: 15px;
        }

        .summary-price {
            color: var(--text-muted);
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
            color: var(--text-muted);
            font-size: 15px;
        }
        
        .summary-total {
            color: #4cd137;
            font-size: 24px;
            font-weight: 900;
            border-top: 1px solid rgba(255,255,255,0.1);
            padding-top: 15px;
            margin-top: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* Invoice Success Screen */
        .invoice-panel {
            background-color: var(--bg-panel);
            padding: 50px 40px;
            border-radius: 8px;
            border-top: 4px solid #4cd137;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }

        .invoice-header {
            font-size: 34px;
            margin-bottom: 20px;
            color: var(--text-main);
        }

        .invoice-body {
            background-color: #121212;
            padding: 30px;
            border-radius: 8px;
            text-align: left;
            margin: 30px auto;
            max-width: 550px;
            box-shadow: inset 0 0 10px rgba(0,0,0,0.5);
            border: 1px solid #222;
        }

        .invoice-line {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            color: var(--text-muted);
            font-size: 16px;
        }
        
        .btn-browse {
            display: inline-block;
            background-color: var(--accent);
            border: none;
            color: #121212;
            padding: 15px 40px;
            border-radius: 4px;
            font-weight: bold;
            text-decoration: none;
            transition: 0.2s;
            margin-top: 25px;
            font-size: 18px;
            text-transform: uppercase;
        }
        
        .btn-browse:hover {
            background-color: var(--accent-hover);
            color: white;
            box-shadow: 0 4px 15px rgba(0, 210, 255, 0.4);
            transform: translateY(-2px);
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <div class="checkout-header-bar">
        <h2 class="checkout-title">Secure Checkout</h2>
    </div>

    <asp:Panel ID="pnlCheckout" runat="server" CssClass="checkout-layout">
        <!-- Payment Form -->
        <div class="checkout-main">
            <h2 class="section-title">Payment Information</h2>
            
            <asp:Label ID="lblError" runat="server" Visible="false" ForeColor="#ff4757" style="display:block; margin-bottom:15px; font-weight:bold; padding: 10px; background: rgba(255, 71, 87, 0.1); border-left: 4px solid #ff4757;"></asp:Label>

            <div class="form-group">
                <label>Cardholder Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="John Doe"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label>Card Number</label>
                <asp:TextBox ID="txtCard" runat="server" CssClass="form-control" placeholder="0000 0000 0000 0000" MaxLength="19"></asp:TextBox>
            </div>
            
            <div class="form-row">
                <div class="form-group" style="flex:1;">
                    <label>Expiration Date</label>
                    <asp:TextBox ID="txtExpiry" runat="server" CssClass="form-control" placeholder="MM/YY" MaxLength="5"></asp:TextBox>
                </div>
                <div class="form-group" style="flex:1;">
                    <label>CVV</label>
                    <asp:TextBox ID="txtCvv" runat="server" CssClass="form-control" placeholder="123" MaxLength="4" TextMode="Password"></asp:TextBox>
                </div>
            </div>

            <p style="color:var(--text-muted); font-size:14px; margin-top:30px; border-top: 1px dashed #333; padding-top: 20px;">
                🔒 Secure 256-bit SSL encryption. This is a simulation sandbox environment. No actual charges will be performed.
            </p>
        </div>

        <!-- Order Summary -->
        <aside class="checkout-sidebar">
            <h2 class="section-title">Order Summary</h2>
            
            <asp:Repeater ID="rptSummary" runat="server">
                <ItemTemplate>
                    <div class="summary-item">
                        <span class="summary-title-text" title='<%# Eval("GameTitle") %>'><%# Eval("GameTitle") %></span>
                        <span class="summary-price"><%# Convert.ToDecimal(Eval("Price")) == 0 ? "Free" : "&#8377;" + Eval("Price") %></span>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <div style="border-top: 1px solid rgba(255,255,255,0.1); margin-top: 20px; padding-top: 15px;">
                <div class="summary-row">
                    <span>Subtotal:</span>
                    <span runat="server" id="lblSubtotal">&#8377; 0.00</span>
                </div>
                <div class="summary-row">
                    <span>Estimated Tax (8%):</span>
                    <span runat="server" id="lblTax">&#8377; 0.00</span>
                </div>
                <div class="summary-total">
                    <span>Total:</span>
                    <span runat="server" id="lblTotal">&#8377; 0.00</span>
                </div>
            </div>

            <asp:Button ID="btnPay" runat="server" Text="Pay Now" CssClass="btn-pay" OnClick="btnPay_Click" 
                        OnClientClick="if(this.value === 'Processing...') return false; this.value='Processing...'; return true;" />
        </aside>
    </asp:Panel>

    <!-- Invoice Screen -->
    <asp:Panel ID="pnlInvoice" runat="server" Visible="false" CssClass="invoice-panel">
        <div style="font-size: 70px; color: #4cd137; margin-bottom: 10px; line-height: 1;">✓</div>
        <h2 class="invoice-header">Payment Successful!</h2>
        <p style="color: var(--text-muted); font-size: 18px;">Thank you for your purchase. A receipt has been generated below.</p>
        
        <div class="invoice-body">
            <h3 style="margin-top:0; border-bottom:1px solid #333; padding-bottom:15px; color:var(--text-main); font-size: 22px;">Digital Receipt</h3>
            
            <div style="padding: 15px 0;">
                <div class="invoice-line">
                    <span>Order ID:</span>
                    <strong style="color:var(--text-main);" runat="server" id="lblOrderId">TXN-000</strong>
                </div>
                <div class="invoice-line">
                    <span>Transaction Date:</span>
                    <strong style="color:var(--text-main);" runat="server" id="lblOrderDate">Today</strong>
                </div>
                <div class="invoice-line">
                    <span>Billed To:</span>
                    <strong style="color:var(--text-main);" runat="server" id="lblOrderName">John Doe</strong>
                </div>
            </div>

            <div style="margin-top:10px; border-top:1px dashed #444; padding-top:20px;">
                <div class="invoice-line">
                    <span>Total Items:</span>
                    <strong style="color:var(--text-main);" runat="server" id="lblOrderItems">0</strong>
                </div>
                <div class="invoice-line" style="font-size: 20px; margin-top: 15px;">
                    <span>Amount Paid:</span>
                    <strong style="color:#4cd137;" runat="server" id="lblOrderTotal">&#8377; 0.00</strong>
                </div>
            </div>
        </div>

        <h3 style="color: var(--accent); margin-bottom: 25px; font-weight: normal;">Your newly purchased games have been deposited into your Library.</h3>
        <a href="Library.aspx" class="btn-browse">Go to Library</a>
    </asp:Panel>

</asp:Content>
