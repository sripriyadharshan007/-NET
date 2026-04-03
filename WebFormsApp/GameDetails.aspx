<%@ Page Title="Game Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GameDetails.aspx.cs" Inherits="WebFormsApp.GameDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .details-container {
            display: flex;
            gap: 40px;
            margin-bottom: 50px;
            background: #1e1e24;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.6);
        }
        .details-image {
            width: 460px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.5);
            flex-shrink: 0;
            object-fit: cover;
        }
        .details-info {
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }
        .details-title {
            font-size: 32px;
            font-weight: 800;
            color: #fff;
            margin-top: 0;
            margin-bottom: 10px;
        }
        .details-rating {
            font-size: 18px;
            color: #ffd700;
            margin-bottom: 20px;
            font-weight: bold;
        }
        .details-genre {
            display: inline-block;
            background: rgba(0, 212, 255, 0.1);
            color: #00d4ff;
            padding: 4px 12px;
            border-radius: 4px;
            font-size: 14px;
            font-weight: bold;
            margin-bottom: 20px;
            width: fit-content;
        }
        .details-desc {
            font-size: 16px;
            line-height: 1.6;
            color: #c6d4df;
            margin-bottom: 30px;
            flex-grow: 1;
        }
        .details-actions {
            display: flex;
            align-items: center;
            gap: 20px;
            background: rgba(0,0,0,0.3);
            padding: 20px;
            border-radius: 6px;
        }
        .details-price {
            font-size: 28px;
            font-weight: bold;
            color: #00d4ff;
        }
        .btn-action {
            padding: 12px 24px;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-cart {
            background: linear-gradient(90deg, #47bfff, #1a44c2);
            color: white;
            flex-grow: 1;
        }
        .btn-wishlist {
            background: #2a2a35;
            color: white;
            border: 1px solid #444;
        }
        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }
        
        /* Reviews Section */
        .reviews-section {
            background: #1e1e24;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.6);
        }
        .reviews-title {
            font-size: 24px;
            color: #fff;
            margin-bottom: 20px;
            border-bottom: 1px solid #333;
            padding-bottom: 10px;
        }
        .review-card {
            background: #2a2a35;
            padding: 20px;
            border-radius: 6px;
            margin-bottom: 15px;
            border-left: 4px solid #00d4ff;
        }
        .review-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 14px;
            color: #9e9e9e;
        }
        .review-user {
            font-weight: bold;
            color: #00d4ff;
            font-size: 16px;
        }
        .review-rating {
            color: #ffd700;
            font-weight: bold;
            font-size: 16px;
        }
        .review-text {
            color: #e0e0e0;
            line-height: 1.5;
        }
        
        .review-form {
            background: #2a2a35;
            padding: 20px;
            border-radius: 6px;
            margin-bottom: 30px;
            border: 1px solid #333;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #e0e0e0;
            font-weight: bold;
        }
        .form-control {
            width: 100%;
            padding: 10px;
            background: #121212;
            border: 1px solid #444;
            color: white;
            border-radius: 4px;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }
        .btn-submit {
            background: #00d4ff;
            color: #121212;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            cursor: pointer;
        }
        .btn-submit:hover {
            background: #3a7bd5;
            color: white;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    
    <asp:Label ID="lblError" runat="server" ForeColor="#ff4b2b" Font-Bold="true" Visible="false"></asp:Label>
    
    <asp:Panel ID="pnlGameDetails" runat="server" Visible="false">
        <div class="details-container">
            <asp:Image ID="imgGame" runat="server" CssClass="details-image" />
            
            <div class="details-info">
                <h1 class="details-title"><asp:Literal ID="litTitle" runat="server"></asp:Literal></h1>
                
                <div class="details-rating">
                    <asp:Literal ID="litRating" runat="server"></asp:Literal> / 5.0 &#9733;
                </div>
                
                <div class="details-genre">
                    <asp:Literal ID="litGenre" runat="server"></asp:Literal>
                </div>
                
                <div class="details-desc">
                    <asp:Literal ID="litDesc" runat="server"></asp:Literal>
                </div>
                
                <div class="details-actions">
                    <div class="details-price">&#8377;<asp:Literal ID="litPrice" runat="server"></asp:Literal></div>
                    <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn-action btn-cart" OnClick="btnAddToCart_Click" />
                    <asp:Button ID="btnAddToWishlist" runat="server" Text="Wishlist &#9829;" CssClass="btn-action btn-wishlist" OnClick="btnAddToWishlist_Click" />
                </div>
            </div>
        </div>

        <div class="reviews-section">
            <h2 class="reviews-title">User Reviews</h2>
            
            <asp:Panel ID="pnlReviewForm" runat="server" CssClass="review-form" Visible="false">
                <h3 style="margin-top:0; color: #fff;">Write a Review</h3>
                <div class="form-group">
                    <label>Rating</label>
                    <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-control" style="width: 250px;">
                        <asp:ListItem Value="5" Text="5 - Masterpiece &#9733;&#9733;&#9733;&#9733;&#9733;"></asp:ListItem>
                        <asp:ListItem Value="4" Text="4 - Great &#9733;&#9733;&#9733;&#9733;"></asp:ListItem>
                        <asp:ListItem Value="3" Text="3 - Good &#9733;&#9733;&#9733;"></asp:ListItem>
                        <asp:ListItem Value="2" Text="2 - Mediocre &#9733;&#9733;"></asp:ListItem>
                        <asp:ListItem Value="1" Text="1 - Poor &#9733;"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Comment</label>
                    <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Share your thoughts on this game..."></asp:TextBox>
                </div>
                <asp:Button ID="btnSubmitReview" runat="server" Text="Post Review" CssClass="btn-submit" OnClick="btnSubmitReview_Click" />
            </asp:Panel>
            
            <asp:Panel ID="pnlLoginPrompt" runat="server" CssClass="review-form">
                <p style="margin:0;">Please <a href="Login.aspx" style="color: #00d4ff; font-weight: bold;">Log in</a> to write a review.</p>
            </asp:Panel>

            <asp:Repeater ID="rptReviews" runat="server">
                <ItemTemplate>
                    <div class="review-card">
                        <div class="review-header">
                            <span class="review-user"><%# Eval("Username") %></span>
                            <span><%# Eval("CreatedAt", "{0:MMM dd, yyyy HH:mm}") %></span>
                        </div>
                        <div class="review-rating">
                            <%# GetStars(Eval("Rating")) %>
                        </div>
                        <div class="review-text" style="margin-top: 10px;">
                            <%# Eval("CommentText") %>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Label ID="lblNoReviews" runat="server" Text="No reviews yet. Be the first to review this game!" ForeColor="#9e9e9e" Visible="false" style="display:block; margin-top:20px;"></asp:Label>
        </div>
    </asp:Panel>
</asp:Content>
