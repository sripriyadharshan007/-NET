<%@ Page Title="Wishlist" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Wishlist.aspx.cs" Inherits="WebFormsApp.Wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Wishlist
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .wishlist-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            padding-bottom: 15px;
            margin-bottom: 30px;
        }

        .wishlist-title {
            font-size: 24px;
            font-weight: 800;
            color: #66c0f4;
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        .user-info {
            color: #8f98a0;
            font-size: 14px;
            background: rgba(102, 192, 244, 0.1);
            padding: 5px 15px;
            border-radius: 20px;
        }
        
        .user-info strong {
            color: #66c0f4;
        }

        .wishlist-item {
            display: flex;
            background-color: #1b2838;
            margin-bottom: 20px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.5);
            transition: all 0.2s ease;
            border: 1px solid transparent;
        }

        .wishlist-item:hover {
            border-color: #66c0f4;
            transform: translateX(5px);
        }

        .item-img-wrapper {
            width: 140px;
            aspect-ratio: 2/3;
            background-color: #000;
            flex-shrink: 0;
        }
        
        .item-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .item-details {
            padding: 15px 25px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .item-title {
            font-size: 18px;
            font-weight: 600;
            color: #ffffff;
            margin: 0 0 5px 0;
        }
        
        .item-date {
            font-size: 11px;
            color: #8f98a0;
            margin-bottom: 15px;
            text-transform: uppercase;
        }

        .item-price {
            font-size: 16px;
            font-weight: 600;
            color: #beee11;
        }

        .item-actions {
            padding: 15px 25px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            gap: 10px;
            min-width: 180px;
            background-color: rgba(0,0,0,0.2);
        }

        .btn-move-cart {
            display: block;
            width: 100%;
            background: linear-gradient( to right, #47bfff 5%, #1a44c2 95%);
            color: white;
            padding: 10px 0;
            border: none;
            border-radius: 2px;
            font-weight: 800;
            font-size: 13px;
            cursor: pointer;
            transition: filter 0.2s;
            text-align: center;
            text-decoration: none;
            text-transform: uppercase;
        }

        .btn-move-cart:hover {
            filter: brightness(1.2);
        }

        .btn-remove {
            background-color: transparent;
            color: #8f98a0;
            border: 1px solid rgba(255,255,255,0.1);
            padding: 8px 0;
            border-radius: 2px;
            cursor: pointer;
            transition: all 0.2s;
            text-align: center;
            text-decoration: none;
            font-size: 12px;
            text-transform: uppercase;
        }

        .btn-remove:hover {
            border-color: #ff4757;
            color: #ff4757;
            background-color: rgba(255, 71, 87, 0.1);
        }

        .empty-state {
            text-align: center;
            padding: 100px 0;
            color: #8f98a0;
        }

        .empty-state-icon {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.3;
        }

        .empty-state-text {
            font-size: 18px;
            margin-bottom: 30px;
        }
        
        .btn-browse {
            display: inline-block;
            background-color: #66c0f4;
            color: #171a21;
            padding: 12px 30px;
            border-radius: 2px;
            font-weight: bold;
            text-decoration: none;
            transition: 0.2s;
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
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="wishlist-header">
        <h2 class="wishlist-title">My Wishlist</h2>
        <div class="user-info">
            Logged in as: <strong id="lblUsername" runat="server">Guest</strong>
        </div>
    </div>

    <!-- Notification message panel for Cart / Remove actions -->
    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="msg-panel">
        <asp:Literal ID="litMessage" runat="server"></asp:Literal>
        <asp:LinkButton ID="btnCloseMsg" runat="server" OnClick="btnCloseMsg_Click" style="color: #4cd137; text-decoration: none; font-size: 24px; line-height: 1;">&times;</asp:LinkButton>
    </asp:Panel>

    <!-- Display shown when wishlist has 0 items -->
    <asp:Panel ID="pnlEmptyWishlist" runat="server" Visible="false" CssClass="empty-state">
        <div class="empty-state-icon">&#9825;</div>
        <div class="empty-state-text">Your wishlist is currently empty.</div>
        <a href="Store.aspx" class="btn-browse">Browse Store</a>
    </asp:Panel>

    <div class="wishlist-container">
        <asp:Repeater ID="rptWishlist" runat="server" OnItemCommand="rptWishlist_ItemCommand">
            <ItemTemplate>
                <div class="wishlist-item">
                    <div class="item-img-wrapper">
                        <img src='<%# WebFormsApp.GameImageHelper.GetImageUrl(Eval("GameTitle").ToString()) %>' 
                             alt='<%# Eval("GameTitle") %>' 
                             onerror='this.src="/images/games/placeholder.jpg";' 
                             loading="lazy" />
                    </div>
                    
                    <div class="item-details">
                        <h3 class="item-title"><%# Eval("GameTitle") %></h3>
                        <div class="item-date">Saved: <%# Convert.ToDateTime(Eval("AddedDate")).ToString("MMM dd, yyyy") %></div>
                        <div class="item-price">
                            <%# Convert.ToDecimal(Eval("Price")) == 0 ? "Free" : "&#8377;" + Eval("Price") %>
                        </div>
                    </div>
                    
                    <div class="item-actions">
                        <asp:LinkButton ID="btnMoveToCart" runat="server" CssClass="btn-move-cart" 
                                        CommandName="MoveToCart" CommandArgument='<%# Eval("WishlistId") %>'>
                            Move to Cart
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnRemove" runat="server" CssClass="btn-remove" 
                                        CommandName="Remove" CommandArgument='<%# Eval("WishlistId") %>'
                                        OnClientClick="return confirm('Remove this game from your Wishlist?');">
                            Remove
                        </asp:LinkButton>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

</asp:Content>
