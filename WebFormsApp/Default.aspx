<%@ Page Title="Store Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebFormsApp._Default" %>
<%@ Import Namespace="WebFormsApp" %>
<%@ Import Namespace="System.Collections.Generic" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Base styling matching the dark Steam theme */
        .home-container {
            font-family: 'Segoe UI', Arial, sans-serif;
            color: white;
            padding-bottom: 60px;
        }

        /* 1. Sub-Navigation Bar */
        .sub-nav {
            background: linear-gradient(to bottom, #2b4967, #192a39);
            box-shadow: 0 4px 8px rgba(0,0,0,0.5);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 0;
            margin-bottom: 30px;
            position: relative;
            z-index: 10;
        }
        .sub-nav-inner {
            width: 100%;
            max-width: 940px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .sub-nav-links {
            display: flex;
            gap: 20px;
            padding: 8px 0;
        }
        .sub-nav-links a {
            color: #d1d9e1;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.8);
            cursor: pointer;
        }
        .sub-nav-links a:hover {
            color: white;
        }
        .sub-nav-search {
            display: flex;
            align-items: center;
        }
        .sub-nav-search input {
            background-color: #316282;
            border: 1px solid #1c364c;
            color: white;
            border-radius: 3px 0 0 3px;
            padding: 5px 10px;
            width: 180px;
            font-size: 13px;
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.4);
            border-right: none;
            outline: none;
        }
        .sub-nav-search button {
            background-color: #67c1f5;
            border: none;
            padding: 6px 10px;
            border-radius: 0 3px 3px 0;
            cursor: pointer;
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.2);
        }

        /* 2. Featured Carousel */
        .carousel-container {
            max-width: 940px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            box-shadow: 0 0 20px rgba(0,0,0,0.6);
            background: #000;
            margin-bottom: 50px;
        }
        .carousel-arrow {
            position: absolute;
            top: 0;
            bottom: 0;
            width: 40px;
            background: linear-gradient(to right, rgba(0,0,0,0.8) 0%, rgba(0,0,0,0) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            color: white;
            cursor: pointer;
            z-index: 5;
            text-shadow: 0 2px 4px rgba(0,0,0,0.8);
            transition: background 0.2s;
        }
        .carousel-arrow.left { left: -50px; background: rgba(0,0,0,0.4); border-radius: 4px 0 0 4px; }
        .carousel-arrow.right { right: -50px; background: rgba(0,0,0,0.4); border-radius: 0 4px 4px 0; }
        .carousel-arrow:hover { background: rgba(255,255,255,0.1); }
        
        .carousel-main {
            display: flex;
            width: 100%;
            position: relative;
        }
        .carousel-large-img {
            flex-grow: 1;
            width: 100%;
            height: 480px;
            object-fit: cover;
        }
        .carousel-content-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            padding: 60px 40px 30px 40px;
            background: linear-gradient(to top, rgba(0,0,0,1) 0%, rgba(0,0,0,0.8) 40%, rgba(0,0,0,0) 100%);
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            pointer-events: none;
        }
        .game-title {
            font-size: 42px;
            color: white;
            margin-bottom: 8px;
            font-weight: 800;
            text-shadow: 2px 2px 20px rgba(0,0,0,0.5);
        }
        .carousel-meta {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
        }
        
        /* Dynamic Carousel Transitions */
        .carousel-view-window {
            overflow: hidden;
            width: 100%;
            height: 480px;
        }
        .carousel-wrapper {
            display: flex;
            transition: transform 0.5s cubic-bezier(0.4, 0, 0.2, 1);
            width: max-content; /* Dynamically based on children */
            height: 100%;
        }
        .carousel-slide {
            width: 940px; /* Fixed container width */
            flex: 0 0 940px; /* Do not shrink/grow */
            display: flex;
            text-decoration: none;
            position: relative;
        }
        
        .carousel-price-tag {
            font-size: 26px;
            color: #beee11;
            font-weight: 900;
            display: flex;
            align-items: center;
            text-shadow: 0 0 15px rgba(190, 238, 17, 0.2);
        }
        .now-available {
            font-size: 14px;
            color: white;
            margin-bottom: 5px;
        }
        .tag-badge {
            background-color: rgba(255,255,255,0.2);
            font-size: 11px;
            padding: 2px 4px;
            border-radius: 2px;
            color: #d1d9e1;
        }

        /* 3. Discounts & Events Grid */
        .section-header {
            max-width: 940px;
            margin: 0 auto 10px auto;
            font-size: 14px;
            color: white;
            font-weight: 500;
            letter-spacing: 1px;
            text-transform: uppercase;
        }
        .discounts-container {
            max-width: 940px;
            margin: 0 auto;
            display: flex;
            gap: 15px;
            position: relative;
            margin-bottom: 50px;
        }
        .discount-col {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 10px;
            position: relative;
            cursor: pointer;
            box-shadow: 0 4px 8px rgba(0,0,0,0.4);
            transition: transform 0.2s;
            height: 350px;
            overflow: hidden;
        }
        .discount-col:hover {
            transform: scale(1.02);
            box-shadow: 0 8px 16px rgba(0,0,0,0.6);
        }
        .discount-col-stack {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        .stack-item {
            flex: 1;
            background: #111a24;
            display: flex;
            flex-direction: column;
            position: relative;
            box-shadow: 0 4px 8px rgba(0,0,0,0.4);
            cursor: pointer;
            transition: transform 0.2s;
            height: 167px;
            overflow: hidden;
        }
        .stack-item:hover {
            transform: scale(1.02);
        }
        
        .promo-large {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .promo-stack-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        /* Discount overlay boxes matching screenshot */
        .discount-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(to right, #001221, #003661);
            padding: 10px;
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
        }
        .stack-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(to right, #001221, #003661);
            padding: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .deal-type {
            font-size: 11px;
            color: #67c1f5;
            text-transform: uppercase;
            font-weight: bold;
            margin-bottom: 4px;
        }
        .discount-block {
            display: flex;
            background: #4c6b22;
            font-size: 26px;
            font-weight: bold;
            color: #a4d007;
            padding: 2px 6px;
        }
        .stack-discount-block {
            display: flex;
            height: 34px;
        }
        .pct {
            background: #4c6b22;
            color: #a4d007;
            padding: 0 6px;
            display: flex;
            align-items: center;
            font-size: 22px;
            font-weight: bold;
        }
        .prices {
            background: #36495b;
            padding: 2px 8px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: flex-end;
            min-width: 50px;
        }
        .old-price {
            color: #738a9e;
            text-decoration: line-through;
            font-size: 11px;
            line-height: 12px;
        }
        .new-price {
            color: #67c1f5;
            font-size: 14px;
            line-height: 14px;
        }

        /* 4. Browse By Category */
        .category-container {
            max-width: 940px;
            margin: 0 auto;
            display: flex;
            gap: 15px;
            position: relative;
        }
        .category-tile {
            flex: 1;
            height: 200px;
            background-color: #1a2737;
            position: relative;
            cursor: pointer;
            box-shadow: 0 4px 8px rgba(0,0,0,0.3);
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: transform 0.2s;
        }
        .category-tile:hover {
            transform: scale(1.03);
            box-shadow: 0 8px 16px rgba(0,0,0,0.5);
        }
        .cat-img {
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            opacity: 0.5;
            transition: opacity 0.2s;
        }
        .category-tile:hover .cat-img { opacity: 0.7; }
        .cat-gradient {
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: linear-gradient(to bottom, rgba(16,21,28,0) 0%, rgba(16,21,28,0.8) 100%);
        }
        .cat-title {
            position: relative;
            z-index: 2;
            background: rgba(255,255,255,0.9);
            color: #1a2737;
            font-weight: 800;
            padding: 4px 12px;
            font-size: 14px;
            border-radius: 2px;
            text-transform: uppercase;
            box-shadow: 0 2px 10px rgba(0,0,0,0.5);
        }

        /* Pager Dots */
        .pager-dots {
            text-align: center;
            margin-top: 15px;
        }
        .dot {
            display: inline-block;
            width: 15px;
            height: 9px;
            background: #3e566b;
            margin: 0 4px;
            border-radius: 2px;
            cursor: pointer;
            transition: background 0.3s;
        }
        .dot.active {
            background: #67c1f5;
            box-shadow: 0 0 8px #67c1f5;
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="home-container">

        <!-- SUB NAV BAR -->
        <div class="sub-nav">
            <div class="sub-nav-inner">
                <div class="sub-nav-links">
                    <a href="Store.aspx">Browse &#9662;</a>
                    <a href="Store.aspx">Recommendations &#9662;</a>
                    <a href="Store.aspx">Categories &#9662;</a>
                    <a href="Store.aspx">Ways to Play</a>
                    <a href="Store.aspx">Special Sections</a>
                </div>
                <div class="sub-nav-search">
                    <input type="text" placeholder="search the store" />
                    <button type="button" onclick="window.location.href='Store.aspx';">&#128269;</button>
                </div>
            </div>
        </div>

        <!-- FEATURED CAROUSEL -->
        <div class="section-header" style="text-transform: capitalize; font-size: 15px;">Featured &amp; Recommended</div>
        <div class="carousel-container" id="mainCarousel">
            <div class="carousel-arrow left" onclick="prevSlide()">&#10094;</div>
            <div class="carousel-arrow right" onclick="nextSlide()">&#10095;</div>
            <div class="carousel-view-window">
                <div id="mainCarouselWrapper" class="carousel-wrapper">

                    <!-- GTA V -->
                    <a href="GameDetails.aspx?id=1" class="carousel-slide">
                        <div class="carousel-main">
                            <img src="https://images.weserv.nl/?url=shared.fastly.steamstatic.com/store_item_assets/steam/apps/271590/library_hero.jpg&w=940" class="carousel-large-img" onerror="this.src='/images/games/grand_theft_auto_v.jpg'" />
                            <div class="carousel-content-overlay">
                                <div class="game-title">Grand Theft Auto V</div>
                                <div class="carousel-meta">
                                    <span class="now-available">Now Available</span>
                                    <span class="tag-badge">Top Seller</span>
                                    <span class="tag-badge">Open World</span>
                                </div>
                                <div class="carousel-price-tag">&#8377; 29.99</div>
                            </div>
                        </div>
                    </a>

                    <!-- Cyberpunk 2077 -->
                    <a href="GameDetails.aspx?id=2" class="carousel-slide">
                        <div class="carousel-main">
                            <img src="https://images.weserv.nl/?url=shared.fastly.steamstatic.com/store_item_assets/steam/apps/1091500/library_hero.jpg&w=940" class="carousel-large-img" onerror="this.src='/images/games/cyberpunk_2077.jpg'" />
                            <div class="carousel-content-overlay">
                                <div class="game-title">Cyberpunk 2077</div>
                                <div class="carousel-meta">
                                    <span class="now-available">Now Available</span>
                                    <span class="tag-badge">Top Seller</span>
                                    <span class="tag-badge">Sci-Fi RPG</span>
                                </div>
                                <div class="carousel-price-tag">&#8377; 59.99</div>
                            </div>
                        </div>
                    </a>

                    <!-- Spider-Man 2 -->
                    <a href="GameDetails.aspx?id=3" class="carousel-slide">
                        <div class="carousel-main">
                            <img src="https://images.weserv.nl/?url=shared.fastly.steamstatic.com/store_item_assets/steam/apps/2544620/library_hero.jpg&w=940" class="carousel-large-img" onerror="this.src='/images/games/spider_man_2.jpg'" />
                            <div class="carousel-content-overlay">
                                <div class="game-title">Spider-Man 2</div>
                                <div class="carousel-meta">
                                    <span class="now-available">Now Available</span>
                                    <span class="tag-badge">Top Seller</span>
                                    <span class="tag-badge">Action</span>
                                </div>
                                <div class="carousel-price-tag">&#8377; 69.99</div>
                            </div>
                        </div>
                    </a>

                    <!-- Red Dead Redemption 2 -->
                    <a href="GameDetails.aspx?id=4" class="carousel-slide">
                        <div class="carousel-main">
                            <img src="https://images.weserv.nl/?url=shared.fastly.steamstatic.com/store_item_assets/steam/apps/1174180/library_hero.jpg&w=940" class="carousel-large-img" onerror="this.src='/images/games/red_dead_redemption_2.jpg'" />
                            <div class="carousel-content-overlay">
                                <div class="game-title">Red Dead Redemption 2</div>
                                <div class="carousel-meta">
                                    <span class="now-available">Now Available</span>
                                    <span class="tag-badge">Award Winner</span>
                                    <span class="tag-badge">Open World</span>
                                </div>
                                <div class="carousel-price-tag">&#8377; 59.99</div>
                            </div>
                        </div>
                    </a>

                </div>
            </div>
        </div>
        <div id="mainCarouselDots" class="pager-dots" style="margin-bottom: 50px;">
            <div class="dot active" onclick="goToSlide(0)"></div>
            <div class="dot" onclick="goToSlide(1)"></div>
            <div class="dot" onclick="goToSlide(2)"></div>
            <div class="dot" onclick="goToSlide(3)"></div>
        </div>

        <!-- DISCOUNTS & EVENTS -->
        <div class="section-header" style="display:flex; justify-content:space-between; align-items:flex-end;">
            <span>Discounts & Events</span>
            <a href="Store.aspx" style="color:white; border: 1px solid #4a6375; padding: 2px 10px; font-size:11px; text-decoration:none; background: rgba(0,0,0,0.2);">BROWSE MORE</a>
        </div>
        <div class="discounts-container">
            <div class="carousel-arrow left" style="left:-40px;">&#10094;</div>
            <div class="carousel-arrow right" style="right:-40px;">&#10095;</div>
            
            <!-- Left Promo (Faked image overlay matching Arkane picture) -->
            <a href="Store.aspx" class="discount-col" style="background: linear-gradient(#e0ba55, #a38133);">
                <div style="font-weight:900; font-size:46px; color:#1a1a1a; text-align:center; margin-top:100px; line-height:1;">ARKANE<br><span style="font-size:18px;">STUDIOS SALE</span></div>
                <div class="discount-overlay" style="background: linear-gradient(to right, #084c61, #0c7395); flex-direction: column; align-items:flex-start;">
                    <div class="deal-type">WEEKEND DEAL</div>
                    <div style="font-size:11px; color:#c6d4df; margin-bottom: 5px;">Offer ends Thursday @ 10:30pm.</div>
                    <div class="discount-block">Up to -80%</div>
                </div>
            </a>

            <!-- Center Promo (Database item) -->
            <a href='GameDetails.aspx?id=<%= DiscountPromoGame.Id %>' class="discount-col">
                <img src="<%= GetImage(DiscountPromoGame) %>" class="promo-large" style="object-position: top;" onerror="this.src='/images/games/placeholder.jpg'" />
                <div class="discount-overlay" style="background: linear-gradient(to right, #084c61, #0c7395); flex-direction: column; align-items:flex-start;">
                    <div style="width: 100%; display: flex; justify-content: space-between; align-items:flex-start; margin-bottom: 5px;">
                        <div>
                            <div class="deal-type">WEEKEND DEAL</div>
                            <div style="font-size:11px; color:#c6d4df;">Offer ends Thursday @ 10:30pm.</div>
                        </div>
                    </div>
                    
                    <div class="stack-discount-block">
                        <div class="pct">-20%</div>
                        <div class="prices">
                            <div class="old-price">&#8377; <%=(DiscountPromoGame.Price * 1.25M).ToString("0.00") %></div>
                            <div class="new-price">&#8377; <%= DiscountPromoGame.Price %></div>
                        </div>
                    </div>
                </div>
            </a>

            <!-- Right Promo Stack -->
            <div class="discount-col-stack">
                <a href='GameDetails.aspx?id=<%= SubPromo1.Id %>' class="stack-item">
                    <img src="<%= GetImage(SubPromo1) %>" class="promo-stack-img" onerror="this.src='/images/games/placeholder.jpg'" />
                    <div class="stack-overlay">
                        <div style="font-size:11px; color:#c6d4df;">Today's deal!</div>
                        <div class="stack-discount-block">
                            <div class="pct">-60%</div>
                            <div class="prices">
                                <div class="old-price">&#8377; <%=(SubPromo1.Price * 2.50M).ToString("0.00") %></div>
                                <div class="new-price">&#8377; <%= SubPromo1.Price %></div>
                            </div>
                        </div>
                    </div>
                </a>
                <a href='GameDetails.aspx?id=<%= SubPromo2.Id %>' class="stack-item">
                    <img src="<%= GetImage(SubPromo2) %>" class="promo-stack-img" style="object-position: bottom;" onerror="this.src='/images/games/placeholder.jpg'" />
                    <div class="stack-overlay">
                        <div style="font-size:11px; color:#c6d4df;">Today's deal!</div>
                        <div class="stack-discount-block">
                            <div class="pct">-85%</div>
                            <div class="prices">
                                <div class="old-price">&#8377; <%=(SubPromo2.Price * 6.66M).ToString("0.00") %></div>
                                <div class="new-price">&#8377; <%= SubPromo2.Price %></div>
                            </div>
                        </div>
                    </div>
                </a>
            </div>
        </div>
        <div class="pager-dots" style="margin-bottom: 50px;">
            <div class="dot active"></div><div class="dot"></div><div class="dot"></div>
            <div class="dot"></div><div class="dot"></div>
        </div>

        <!-- BROWSE BY CATEGORY -->
        <div class="section-header">Browse By Category</div>
        <div class="category-container">
            <div class="carousel-arrow left" style="left:-40px;">&#10094;</div>
            <div class="carousel-arrow right" style="right:-40px;">&#10095;</div>
            
            <a href="Store.aspx?category=Racing" class="category-tile" style="background:#111b26;">
                <img src="/images/games/forza_horizon_5.jpg" class="cat-img" onerror="this.src='/images/games/placeholder.jpg'" />
                <div class="cat-gradient"></div>
                <div class="cat-title">RACING</div>
            </a>
            <a href="Store.aspx?category=Free to Play" class="category-tile" style="background:#09324c;">
                <img src="/images/games/apex_legends.jpg" class="cat-img" onerror="this.src='/images/games/placeholder.jpg'" />
                <div class="cat-gradient"></div>
                <div class="cat-title">FREE TO PLAY</div>
            </a>
            <a href="Store.aspx?category=Action" class="category-tile" style="background:#2a2b27;">
                <img src="/images/games/god_of_war_ragnarok.jpg" class="cat-img" onerror="this.src='/images/games/placeholder.jpg'" />
                <div class="cat-gradient"></div>
                <div class="cat-title">ACTION</div>
            </a>
            <a href="Store.aspx?category=Sci-Fi" class="category-tile" style="background:#102237;">
                <img src="/images/games/cyber_nexus_2077.jpg" class="cat-img" onerror="this.src='/images/games/placeholder.jpg'" />
                <div class="cat-gradient"></div>
                <div class="cat-title">SCI-FI</div>
            </a>
            <a href="Store.aspx?category=Open World" class="category-tile" style="background:#2a2b27;">
                <img src="/images/games/grand_theft_auto_vi.jpg" class="cat-img" onerror="this.src='/images/games/placeholder.jpg'" />
                <div class="cat-gradient"></div>
                <div class="cat-title">OPEN WORLD</div>
            </a>
            <a href="Store.aspx?category=RPG" class="category-tile" style="background:#1a1a1a;">
                <img src="/images/games/baldurs_gate_3.jpg" class="cat-img" onerror="this.src='/images/games/placeholder.jpg'" />
                <div class="cat-gradient"></div>
                <div class="cat-title">RPG</div>
            </a>
        </div>
        <div class="pager-dots">
            <div class="dot active"></div><div class="dot"></div><div class="dot"></div>
            <div class="dot"></div>
        </div>
    </div>

    <script>
        let currentSlide = 0;
        let totalSlides = 0;
        let wrapper;
        let dots;
        let autoInterval;

        document.addEventListener('DOMContentLoaded', () => {
            wrapper = document.getElementById('mainCarouselWrapper');
            dots = document.querySelectorAll('#mainCarouselDots .dot');
            
            if (wrapper) {
                totalSlides = wrapper.children.length;
            }
            
            if (totalSlides > 0) {
                updateSlide(); // Initial sync
                resetInterval();
            }

            // Pause on hover
            const carousel = document.getElementById('mainCarousel');
            if (carousel) {
                carousel.addEventListener('mouseenter', () => clearInterval(autoInterval));
                carousel.addEventListener('mouseleave', resetInterval);
            }
        });

        function updateSlide() {
            wrapper.style.transform = `translateX(-${currentSlide * 940}px)`;
            dots.forEach((dot, index) => {
                dot.classList.toggle('active', index === currentSlide);
            });
        }

        function nextSlide() {
            currentSlide = (currentSlide + 1) % totalSlides;
            updateSlide();
            resetInterval();
        }

        function prevSlide() {
            if (totalSlides === 0) return;
            currentSlide = (currentSlide - 1 + totalSlides) % totalSlides;
            updateSlide();
            resetInterval();
        }

        function goToSlide(index) {
            currentSlide = index;
            updateSlide();
            resetInterval();
        }

        function resetInterval() {
            if (autoInterval) clearInterval(autoInterval);
            autoInterval = setInterval(nextSlide, 5000);
        }
    </script>
</asp:Content>
