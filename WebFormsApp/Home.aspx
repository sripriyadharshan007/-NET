<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WebFormsApp.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Home
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .section-title {
            font-size: 24px;
            font-weight: 800;
            color: #66c0f4;
            margin: 40px 0 20px 0;
            text-transform: uppercase;
            letter-spacing: 2px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .section-title::after {
            content: "";
            flex-grow: 1;
            height: 1px;
            background: linear-gradient(to right, rgba(102, 192, 244, 0.5), transparent);
        }

        .game-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 25px;
            margin-bottom: 50px;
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
            position: relative;
        }

        .game-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 12px 30px rgba(102, 192, 244, 0.2);
            border-color: #66c0f4;
            z-index: 10;
        }

        .game-img-wrapper {
            width: 100%;
            aspect-ratio: 16/9; /* Landing page often uses wider thumbnails */
            overflow: hidden;
            background: #000;
        }

        .game-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
        }

        .game-card:hover .game-img-wrapper img {
            transform: scale(1.1);
        }

        .game-info {
            padding: 15px;
            background: linear-gradient(rgba(27, 40, 56, 0) 0%, #1b2838 100%);
            border-top: 1px solid rgba(255,255,255,0.05);
        }

        .game-title {
            font-size: 16px;
            font-weight: bold;
            margin: 0 0 12px 0;
            color: white;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .game-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .game-price {
            font-size: 15px;
            font-weight: 800;
            color: #beee11;
            background: rgba(190, 238, 17, 0.1);
            padding: 4px 10px;
            border-radius: 2px;
        }

        .game-price.free {
            color: #66c0f4;
            background: rgba(102, 192, 244, 0.1);
        }

        .game-rating {
            font-size: 13px;
            color: #fbc531;
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .btn-details {
            display: block;
            width: 100%;
            text-align: center;
            background-color: rgba(255,255,255,0.05);
            color: #c6d4df;
            padding: 10px 0;
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 2px;
            text-decoration: none;
            font-weight: bold;
            font-size: 13px;
            transition: all 0.2s;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .btn-details:hover {
            background-color: #66c0f4;
            color: #171a21;
            border-color: #66c0f4;
        }
        
        .rec-tag {
            position: absolute;
            top: 10px;
            left: 10px;
            background: #ff4757;
            color: white;
            padding: 2px 8px;
            font-size: 10px;
            font-weight: 900;
            border-radius: 2px;
            z-index: 5;
            text-transform: uppercase;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    
    <!-- AI Personalized Recommendation Section -->
    <asp:Panel ID="pnlRecommended" runat="server" Visible="false">
        <h2 class="section-title" style="color: #ff4757;">Recommended for You</h2>
        <div class="game-grid">
            <asp:Repeater ID="rptRecommendedGames" runat="server" OnItemCommand="rptGames_ItemCommand">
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
                            <h3 class="game-title" title='<%# Eval("Title") %>'><%# Eval("Title") %></h3>
                            
                            <div class="game-meta">
                                <span class='<%# Convert.ToDecimal(Eval("Price")) == 0 ? "game-price free" : "game-price" %>'>
                                    <%# Convert.ToDecimal(Eval("Price")) == 0 ? "Free" : "&#8377;" + Eval("Price") %>
                                </span>
                                <span class="game-rating">★ <%# Eval("Rating") %></span>
                            </div>
                            
                            <asp:LinkButton ID="btnViewDetails" runat="server" CssClass="btn-details" 
                                            CommandName="ViewDetails" CommandArgument='<%# Eval("Id") %>'>
                                VIEW PRODUCT
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </asp:Panel>

    <h2 class="section-title">Featured Games</h2>
    <div class="game-grid">
        <asp:Repeater ID="rptFeaturedGames" runat="server" OnItemCommand="rptGames_ItemCommand">
            <ItemTemplate>
                <div class="game-card">
                    <div class="game-img-wrapper">
                        <img src='<%# WebFormsApp.GameImageHelper.GetImageUrl(Eval("Title").ToString()) %>' 
                             alt='<%# Eval("Title") %>' 
                             onerror='this.src="/images/games/placeholder.jpg";' 
                             loading="lazy" />
                    </div>
                    
                    <div class="game-info">
                        <h3 class="game-title" title='<%# Eval("Title") %>'><%# Eval("Title") %></h3>
                        
                        <div class="game-meta">
                            <span class='<%# Convert.ToDecimal(Eval("Price")) == 0 ? "game-price free" : "game-price" %>'>
                                <%# Convert.ToDecimal(Eval("Price")) == 0 ? "Free" : "&#8377;" + Eval("Price") %>
                            </span>
                            <span class="game-rating">★ <%# Eval("Rating") %></span>
                        </div>
                        
                        <a href='GameDetails.aspx?id=<%# Eval("Id") %>' class="btn-details">
                            VIEW PRODUCT
                        </a>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <h2 class="section-title">Trending Now</h2>
    <div class="game-grid">
        <asp:Repeater ID="rptTrendingGames" runat="server" OnItemCommand="rptGames_ItemCommand">
            <ItemTemplate>
                <div class="game-card">
                    <div class="game-img-wrapper">
                        <img src='<%# WebFormsApp.GameImageHelper.GetImageUrl(Eval("Title").ToString()) %>' 
                             alt='<%# Eval("Title") %>' 
                             onerror='this.src="/images/games/placeholder.jpg";' 
                             loading="lazy" />
                    </div>
                    
                    <div class="game-info">
                        <h3 class="game-title" title='<%# Eval("Title") %>'><%# Eval("Title") %></h3>
                        
                        <div class="game-meta">
                            <span class='<%# Convert.ToDecimal(Eval("Price")) == 0 ? "game-price free" : "game-price" %>'>
                                <%# Convert.ToDecimal(Eval("Price")) == 0 ? "Free" : "&#8377;" + Eval("Price") %>
                            </span>
                            <span class="game-rating">★ <%# Eval("Rating") %></span>
                        </div>
                        
                        <a href='GameDetails.aspx?id=<%# Eval("Id") %>' class="btn-details">
                            VIEW PRODUCT
                        </a>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

</asp:Content>
