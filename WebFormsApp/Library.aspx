<%@ Page Title="Game Library" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Library.aspx.cs" Inherits="WebFormsApp.Library" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Library
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .lib-header-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            padding-bottom: 15px;
            margin-bottom: 30px;
        }

        .lib-title {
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

        .lib-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(210px, 1fr));
            gap: 25px;
        }

        .lib-item {
            background-color: #1b2838;
            border-radius: 0;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.5);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            display: flex;
            flex-direction: column;
            border: 1px solid transparent;
        }

        .lib-item:hover {
            transform: scale(1.03);
            box-shadow: 0 8px 25px rgba(102, 192, 244, 0.2);
            border-color: #66c0f4;
            z-index: 10;
        }

        .item-img-wrapper {
            width: 100%;
            aspect-ratio: 2/3;
            overflow: hidden;
            background-color: #000;
        }
        
        .item-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .lib-item:hover .item-img-wrapper img {
            transform: scale(1.1);
        }

        .item-details {
            padding: 12px;
            background: linear-gradient(rgba(0,0,0,0) 0%, rgba(0,0,0,0.5) 100%);
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .item-title {
            font-size: 15px;
            font-weight: 500;
            color: #ffffff;
            margin: 0 0 4px 0;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        
        .item-date {
            font-size: 11px;
            color: #8f98a0;
            margin-bottom: 12px;
            text-transform: uppercase;
        }

        .btn-download {
            display: block;
            width: 100%;
            background: linear-gradient( to right, #47bfff 5%, #1a44c2 95%);
            color: white;
            text-align: center;
            padding: 8px 0;
            border: none;
            border-radius: 2px;
            font-weight: 800;
            font-size: 12px;
            cursor: pointer;
            transition: filter 0.2s;
            text-transform: uppercase;
        }

        .btn-download:hover {
            filter: brightness(1.2);
        }

        .btn-download.downloading {
            background: #4cd137 !important;
            color: #121212 !important;
        }
        
        /* Empty State */
        .empty-lib {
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
            margin-top: 20px;
            font-size: 14px;
        }
        
        .btn-browse:hover {
            background-color: #47bfff;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="lib-header-bar">
        <h2 class="lib-title">My Games Library</h2>
        <div class="user-info">
            Logged in as: <strong id="lblUsername" runat="server">Guest</strong>
        </div>
    </div>

    <!-- Script to simulate realistic game download interaction -->
    <script>
        function simulateDownload(btn) {
            if(btn.value !== 'Downloading...' && !btn.classList.contains('downloading')) {
                btn.value = 'Preparing...';
                btn.style.pointerEvents = 'none';
                
                setTimeout(function() {
                    var progress = 0;
                    var interval = setInterval(function() {
                        progress += Math.floor(Math.random() * 20) + 10;
                        if(progress >= 100) {
                            clearInterval(interval);
                            btn.value = 'Play Now';
                            btn.style.pointerEvents = 'auto';
                            btn.classList.add('downloading');
                            btn.onclick = function() { alert('Launching Game Engine...'); return false; };
                        } else {
                            btn.value = 'Downloading... (' + progress + '%)';
                        }
                    }, 400);
                }, 600);
            }
            return false;
        }
    </script>

    <asp:Panel ID="pnlEmptyLibrary" runat="server" Visible="false" CssClass="empty-lib">
        <h3 style="color: var(--text-main);">No games found</h3>
        <p style="color: var(--text-muted); margin-bottom: 20px;">Your game library is empty. Visit the store to discover incredible titles.</p>
        <a href="Store.aspx" class="btn-browse">Browse Catalog</a>
    </asp:Panel>

    <div class="lib-grid">
        <asp:Repeater ID="rptLibrary" runat="server">
            <ItemTemplate>
                <div class="lib-item">
                    <a href='GameDetails.aspx?id=<%# Eval("GameId") %>' style="text-decoration: none;">
                        <div class="item-img-wrapper">
                            <img src='<%# WebFormsApp.GameImageHelper.GetImageUrl(Eval("GameTitle").ToString(), Eval("ImageUrl")) %>' 
                                 alt='<%# Eval("GameTitle") %>' 
                                 onerror='this.src="/images/games/placeholder.jpg";' 
                                 loading="lazy" />
                        </div>
                    </a>
                    
                    <div class="item-details">
                        <a href='GameDetails.aspx?id=<%# Eval("GameId") %>' style="text-decoration: none;">
                            <h3 class="item-title" title='<%# Eval("GameTitle") %>'><%# Eval("GameTitle") %></h3>
                        </a>
                        <div class="item-date">Purchased: <%# Convert.ToDateTime(Eval("PurchaseDate")).ToString("MMM dd, yyyy") %></div>
                        
                        <asp:Button ID="btnDownload" runat="server" CssClass="btn-download" Text="Download" OnClientClick="return simulateDownload(this);" />
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

</asp:Content>
