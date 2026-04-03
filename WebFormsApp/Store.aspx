<%@ Page Title="Store" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Store.aspx.cs" Inherits="WebFormsApp.Store" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Browse Store
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .store-layout {
            display: flex;
            gap: 30px;
            margin-top: 10px;
        }



        .store-main {
            flex-grow: 1;
        }

        .search-container {
            display: flex;
            margin-bottom: 30px;
            background-color: #171a21;
            border-radius: 3px;
            padding: 5px;
            border: 1px solid #333;
        }

        .search-input {
            flex-grow: 1;
            padding: 10px 15px;
            border: none;
            background-color: transparent;
            color: white;
            font-size: 15px;
            outline: none;
        }

        .btn-search {
            padding: 0 20px;
            background-color: #66c0f4;
            color: #171a21;
            border: none;
            border-radius: 2px;
            font-weight: bold;
            cursor: pointer;
        }

        .games-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(210px, 1fr));
            gap: 20px;
        }

        .game-card {
            background-color: #1b2838;
            border-radius: 0;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.5);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            display: flex;
            flex-direction: column;
            border: 1px solid transparent;
        }

        .game-card:hover {
            transform: scale(1.03);
            box-shadow: 0 8px 25px rgba(102, 192, 244, 0.2);
            border-color: #66c0f4;
            z-index: 10;
        }

        .game-img-wrapper {
            width: 100%;
            aspect-ratio: 2/3; /* Traditional game cover ratio */
            overflow: hidden;
            background-color: #000;
            position: relative;
        }

        .game-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .game-card:hover .game-img-wrapper img {
            transform: scale(1.1);
            filter: brightness(1.1);
        }

        .game-info {
            padding: 12px;
            background: linear-gradient(rgba(0,0,0,0) 0%, rgba(0,0,0,0.5) 100%);
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .game-title {
            font-size: 15px;
            font-weight: 500;
            color: #ffffff;
            margin: 0 0 4px 0;
            line-height: 1.2;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .game-genre {
            color: #8f98a0;
            font-size: 12px;
            margin-bottom: 10px;
        }

        .game-footer {
            margin-top: auto;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .price-rating {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .game-price {
            font-size: 14px;
            color: #beee11; /* Epic-style bright green */
            font-weight: 600;
        }

        .game-rating {
            font-size: 12px;
            color: #fbc531;
        }

        .game-actions {
            display: grid;
            grid-template-columns: 1fr 40px;
            gap: 6px;
        }

        .btn-cart {
            background-color: #67c1f5;
            color: white;
            padding: 8px;
            border-radius: 2px;
            font-size: 13px;
            font-weight: 600;
            text-align: center;
            text-decoration: none;
            transition: background 0.2s;
        }

        .btn-cart:hover {
            background-color: #47bfff;
        }

        .btn-wishlist {
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: rgba(255,255,255,0.1);
            color: #fff;
            border-radius: 2px;
            text-decoration: none;
            font-size: 18px;
        }

        .btn-wishlist:hover {
            background-color: #ff4757;
        }

        .db-status {
            background-color: rgba(102, 192, 244, 0.1);
            border-left: 4px solid #66c0f4;
            padding: 15px;
            margin-bottom: 25px;
            color: #c6d4df;
            font-size: 13px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="store-layout">


        <!-- Main Store Area -->
        <section class="store-main">
            <asp:Panel ID="pnlDbStatus" runat="server" Visible="false" CssClass="db-status">
                <asp:Literal ID="litDbStatusMessage" runat="server"></asp:Literal>
            </asp:Panel>

            <div class="search-container">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search for games by title..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-search" OnClick="btnSearch_Click" />
            </div>

            <div class="games-grid">
                <asp:Repeater ID="rptStoreGames" runat="server" OnItemCommand="rptStoreGames_ItemCommand">
                    <ItemTemplate>
                        <div class="game-card">
                            <a href='GameDetails.aspx?id=<%# Eval("Id") %>' style="text-decoration: none;">
                                <div class="game-img-wrapper">
                                    <img src='<%# WebFormsApp.GameImageHelper.GetImageUrl(Eval("Title").ToString(), Eval("ImageUrl")) %>' 
                                         alt='<%# Eval("Title") %>' 
                                         onerror='this.src="/images/games/placeholder.jpg";' 
                                         loading="lazy" />
                                </div>
                            </a>
                            
                            <div class="game-info">
                                <a href='GameDetails.aspx?id=<%# Eval("Id") %>' style="text-decoration: none;">
                                    <h3 class="game-title" title='<%# Eval("Title") %>'><%# Eval("Title") %></h3>
                                </a>
                                <div class="game-genre"><%# Eval("Genre") %></div>
                                
                                <div class="game-footer">
                                    <div class="price-rating">
                                        <span class="game-price">
                                            <%# Convert.ToDecimal(Eval("Price")) == 0 ? "Free to Play" : "&#8377;" + Eval("Price") %>
                                        </span>
                                        <span class="game-rating">★ <%# Eval("Rating") %></span>
                                    </div>
                                    
                                    <div class="game-actions">
                                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-cart" 
                                                        CommandName="AddToCart" CommandArgument='<%# Eval("Id") %>'>
                                            ADD TO CART
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnAddWishlist" runat="server" CssClass="btn-wishlist" 
                                                        CommandName="AddToWishlist" CommandArgument='<%# Eval("Id") %>' title="Add to Wishlist">
                                            ♡
                                        </asp:LinkButton>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            
            <asp:Label ID="lblNoResults" runat="server" Visible="false" ForeColor="#e0e0e0" Font-Size="18px" 
                       style="display:block; text-align:center; margin-top:50px; font-weight: bold;">
                No games found matching your filters. Try adjusting your search.
            </asp:Label>
        </section>
    </div>

    <!-- Script to simulate notification dialogs without leaving the page -->
    <script>
        function showNotification(message) {
            alert(message);
        }
    </script>
</asp:Content>
