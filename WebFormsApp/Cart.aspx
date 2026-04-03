<%@ Page Title="Shopping Cart" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="WebFormsApp.Cart" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Shopping Cart
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .cart-title-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 25px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            padding-bottom: 15px;
        }

        .cart-header {
            font-size: 24px;
            font-weight: 800;
            color: #66c0f4;
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .cart-container {
            display: flex;
            gap: 30px;
            align-items: flex-start;
        }

        .cart-items {
            flex: 1;
        }
        
        .cart-sidebar {
            width: 320px;
            background-color: #1b2838;
            padding: 25px;
            border-radius: 4px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.5);
            position: sticky;
            top: 100px;
            flex-shrink: 0;
        }

        /* Cart Item Styles */
        .cart-item {
            display: flex;
            background-color: #1b2838;
            margin-bottom: 12px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
            transition: border-color 0.2s;
            border: 1px solid transparent;
        }

        .cart-item:hover {
            border-color: #66c0f4;
        }

        .item-img-wrapper {
            width: 160px;
            aspect-ratio: 16/9;
            background-color: #000;
            flex-shrink: 0;
        }
        
        .item-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .item-details {
            padding: 12px 20px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .item-title {
            font-size: 16px;
            font-weight: 600;
            color: #ffffff;
            margin: 0 0 5px 0;
        }
        
        .item-platform {
            font-size: 11px;
            color: #8f98a0;
            text-transform: uppercase;
        }

        .item-actions {
            padding: 12px 20px;
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            justify-content: center;
            min-width: 130px;
            background-color: rgba(0,0,0,0.2);
        }

        .item-price {
            font-size: 16px;
            font-weight: 600;
            color: #beee11;
            margin-bottom: 8px;
        }

        .btn-remove {
            color: #8f98a0;
            background: transparent;
            border: none;
            cursor: pointer;
            font-size: 12px;
            text-decoration: underline;
            padding: 0;
            transition: color 0.2s;
        }
        
        .btn-remove:hover {
            color: #ff4757;
        }

        /* Order Summary Styles */
        .summary-title {
            font-size: 14px;
            font-weight: 700;
            color: #66c0f4;
            margin-bottom: 20px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            color: #c6d4df;
            font-size: 14px;
        }
        
        .summary-row.total {
            color: #ffffff;
            font-size: 18px;
            font-weight: 800;
            border-top: 1px solid rgba(255,255,255,0.1);
            padding-top: 15px;
            margin-top: 15px;
        }

        .total-amount {
            color: #beee11;
        }

        .btn-checkout {
            width: 100%;
            background: linear-gradient( to right, #47bfff 5%, #1a44c2 95%);
            color: white;
            border: none;
            padding: 14px;
            border-radius: 2px;
            font-weight: 800;
            font-size: 14px;
            cursor: pointer;
            transition: filter 0.2s;
            margin-top: 20px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .btn-checkout:hover {
            filter: brightness(1.2);
        }
        
        /* Empty State */
        .empty-cart {
            text-align: center;
            padding: 100px 0;
            color: #8f98a0;
        }
        
        .empty-icon {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.3;
        }
        
        .btn-browse {
            display: inline-block;
            background-color: #66c0f4;
            color: #171a21;
            padding: 10px 25px;
            border-radius: 2px;
            font-weight: bold;
            text-decoration: none;
            transition: 0.2s;
            margin-top: 25px;
            font-size: 14px;
        }
        
        .btn-browse:hover {
            background-color: #47bfff;
        }

        .msg-panel {
            background-color: rgba(102, 192, 244, 0.1);
            border-left: 4px solid #66c0f4;
            padding: 15px 20px;
            margin-bottom: 25px;
            color: #c6d4df;
            font-size: 13px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .checkout-success {
            background-color: #1b2838;
            padding: 60px;
            border-radius: 4px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        }
        .checkout-success h2 {
            font-size: 28px;
            color: #66c0f4;
            margin-bottom: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="cart-title-bar">
        <h2 class="cart-header">Your Shopping Cart</h2>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="msg-panel">
        <asp:Literal ID="litMessage" runat="server"></asp:Literal>
        <asp:LinkButton ID="btnCloseMsg" runat="server" OnClick="btnCloseMsg_Click" style="color: #4cd137; text-decoration: none; font-size: 24px; line-height: 1;">&times;</asp:LinkButton>
    </asp:Panel>

    <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="checkout-success">
        <h2>🎉 Payment Successful!</h2>
        <p style="color: var(--text-muted); font-size: 18px; margin-bottom: 30px;">
            Thank you for your purchase. Your games are now available in your Library section.
        </p>
        <a href="Library.aspx" class="btn-browse" style="margin-top:0;">Go Download Games</a>
    </asp:Panel>

    <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false" CssClass="empty-cart">
        <div class="empty-icon">Cart</div>
        <h3 style="font-size: 24px;">Your cart is empty</h3>
        <p style="color: var(--text-muted); font-size: 16px;">Looks like you haven't added any games to your cart yet.</p>
        <a href="Store.aspx" class="btn-browse">Browse catalog</a>
    </asp:Panel>

    <asp:Panel ID="pnlCartContent" runat="server" CssClass="cart-container">
        
        <div class="cart-items">
            <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
                <ItemTemplate>
                    <div class="cart-item">
                        <div class="item-img-wrapper">
                            <img src='<%# WebFormsApp.GameImageHelper.GetImageUrl(Eval("GameTitle").ToString()) %>' 
                                 alt='<%# Eval("GameTitle") %>' 
                                 onerror='this.src="/images/games/placeholder.jpg";' 
                                 loading="lazy" />
                        </div>
                        
                        <div class="item-details">
                            <h3 class="item-title"><%# Eval("GameTitle") %></h3>
                            <div class="item-platform">Windows/Mac/Linux • Digital Download</div>
                        </div>
                        
                        <div class="item-actions">
                            <div class="item-price">
                                <%# Convert.ToDecimal(Eval("Price")) == 0 ? "Free" : "&#8377;" + Eval("Price") %>
                            </div>
                            <asp:LinkButton ID="btnRemove" runat="server" CssClass="btn-remove" 
                                            CommandName="Remove" CommandArgument='<%# Eval("CartId") %>'>
                                (Remove)
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <aside class="cart-sidebar">
            <div class="summary-title">Order Summary</div>
            
            <div class="summary-row">
                <span>Items:</span>
                <span runat="server" id="lblItemCount">0</span>
            </div>
            
            <div class="summary-row">
                <span>Subtotal:</span>
                <span runat="server" id="lblSubtotal">&#8377; 0.00</span>
            </div>
            
            <div class="summary-row">
                <span>Estimated Tax (8%):</span>
                <span runat="server" id="lblTax">&#8377; 0.00</span>
            </div>
            
            <div class="summary-row total">
                <span>Total:</span>
                <span runat="server" id="lblTotal" class="total-amount">&#8377; 0.00</span>
            </div>
            
            <asp:Button ID="btnCheckout" runat="server" Text="Secure Checkout" CssClass="btn-checkout" OnClick="btnCheckout_Click" 
                        OnClientClick="this.value='Processing...'; this.style.backgroundColor='#fff'; this.style.color='#121212';" />
            
            <div style="text-align: center; margin-top: 15px; font-size: 12px; color: var(--text-muted);">
                🔒 256-bit Secure Encryption
            </div>
        </aside>

    </asp:Panel>

</asp:Content>
