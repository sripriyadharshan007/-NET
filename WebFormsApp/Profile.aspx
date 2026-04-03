<%@ Page Title="Profile Settings" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="WebFormsApp.Profile" %>

<asp:Content ID="HeaderContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-container {
            display: flex;
            min-height: calc(100vh - 180px);
            background-color: #1b2838;
            border-radius: 4px;
            overflow: hidden;
            box-shadow: 0 8px 32px rgba(0,0,0,0.4);
            margin: 20px 0;
        }

        /* Sidebar Styles */
        .profile-sidebar {
            width: 280px;
            background-color: #171a21;
            border-right: 1px solid rgba(255,255,255,0.05);
            display: flex;
            flex-direction: column;
        }

        .sidebar-header {
            padding: 24px;
            color: #1a9fff;
            text-transform: uppercase;
            font-size: 18px;
            font-weight: 800;
            letter-spacing: 1.5px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        .sidebar-menu {
            list-style: none;
            padding: 10px 0;
            margin: 0;
            overflow-y: auto;
        }

        .menu-item {
            display: flex;
            align-items: center;
            padding: 12px 24px;
            color: #b8b6b4;
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            transition: all 0.2s ease;
            cursor: pointer;
            border-left: 3px solid transparent;
        }

        .menu-item svg {
            width: 20px;
            height: 20px;
            margin-right: 15px;
            fill: currentColor;
            opacity: 0.7;
        }

        .menu-item:hover {
            color: #ffffff;
            background-color: rgba(255,255,255,0.05);
        }

        .menu-item.active {
            color: #ffffff;
            background-color: #3d4450;
            border-left-color: #1a9fff;
        }

        .menu-item.active svg {
            opacity: 1;
        }

        /* Content Area Styles */
        .profile-content {
            flex: 1;
            padding: 40px;
            background: linear-gradient(135deg, #1b2838 0%, #171a21 100%);
        }

        .section-title {
            font-size: 28px;
            color: #ffffff;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
        }

        .user-card {
            background: rgba(0,0,0,0.3);
            border-radius: 8px;
            padding: 30px;
            max-width: 600px;
            border: 1px solid rgba(255,255,255,0.1);
        }

        .info-row {
            display: flex;
            margin-bottom: 20px;
            align-items: center;
        }

        .info-label {
            width: 150px;
            color: #1a9fff;
            font-weight: bold;
            font-size: 14px;
            text-transform: uppercase;
        }

        .info-value {
            color: #e0e0e0;
            font-size: 16px;
        }

        .btn-edit {
            background-color: #3d4450;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
            transition: background 0.3s;
            margin-top: 20px;
        }

        .btn-edit:hover {
            background-color: #4c5464;
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="profile-container">
        <!-- Sidebar -->
        <div class="profile-sidebar">
            <div class="sidebar-header">Steam Settings</div>
            <div class="sidebar-menu">
                <a class="menu-item active">
                    <svg viewBox="0 0 24 24"><path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/></svg>
                    Account
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M16 11c1.66 0 2.99-1.34 2.99-3S17.66 5 16 5c-1.66 0-3 1.34-3 3s1.34 3 3 3zm-8 0c1.66 0 2.99-1.34 2.99-3S9.66 5 8 5C6.34 5 5 6.34 5 8s1.34 3 3 3zm0 2c-2.33 0-7 1.17-7 3.5V19h14v-2.5c0-2.33-4.67-3.5-7-3.5zm8 0c-.29 0-.62.02-.97.05 1.16.84 1.97 1.97 1.97 3.45V19h6v-2.5c0-2.33-4.67-3.5-7-3.5z"/></svg>
                    Friends & Chat
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M16.5 13c-1.2 0-3.07.34-4.5 1-1.43-.67-3.3-1-4.5-1C5.33 13 1 15.17 1 17.5V20h22v-2.5c0-2.33-4.33-4.5-6.5-4.5zM7.5 11c1.66 0 3-1.34 3-3s-1.34-3-3-3-3 1.34-3 3 1.34 3 3 3zm9 0c1.66 0 3-1.34 3-3s-1.34-3-3-3-3 1.34-3 3 1.34 3 3 3z"/></svg>
                    Family
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4zm0 10.99h7c-.53 4.12-3.28 7.79-7 8.94V12H5V6.3l7-3.11v8.8z"/></svg>
                    Security
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M12 22c1.1 0 2-.9 2-2h-4c0 1.1.89 2 2 2zm6-6v-5c0-3.07-1.64-5.64-4.5-6.32V4c0-.83-.67-1.5-1.5-1.5s-1.5.67-1.5 1.5v.68C7.63 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z"/></svg>
                    Notifications
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M21 2H3c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h7l-2 3v1h8v-1l-2-3h7c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zm0 14H3V4h18v12z"/></svg>
                    Interface
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M20 4H4v2h16V4zm1 10v-2l-1-5H4l-1 5v2h1v6h10v-6h4v6h2v-6h1zm-9 4H6v-4h6v4z"/></svg>
                    Store
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M4 6H2v14c0 1.1.9 2 2 2h14v-2H4V6zm16-4H8c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zm-1 9H9V9h10v2zm-4 4H9v-2h6v2zm4-8H9V5h10v2z"/></svg>
                    Library
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M19 9h-4V3H9v6H5l7 7 7-7zM5 18v2h14v-2H5z"/></svg>
                    Downloads
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M20 4H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm-5 14H4v-4h11v4zm0-5H4V9h11v4zm5 5h-4V9h4v9z"/></svg>
                    Storage
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M19.35 10.04C18.67 6.59 15.64 4 12 4 9.11 4 6.6 5.64 5.35 8.04 2.34 8.36 0 10.91 0 14c0 3.31 2.69 6 6 6h13c2.76 0 5-2.24 5-5 0-2.64-2.05-4.78-4.65-4.96z"/></svg>
                    Cloud
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M21 6H3c-1.1 0-2 .9-2 2v8c0 1.1.9 2 2 2h18c1.1 0 2-.9 2-2V8c0-1.1-.9-2-2-2zm-10 7H8v3H6v-3H3v-2h3V8h2v3h3v2zm4.5 2c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5zm4-3c-.83 0-1.5-.67-1.5-1.5S18.67 9 19.5 9s1.5.67 1.5 1.5-.67 1.5-1.5 1.5z"/></svg>
                    In Game
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8zm0-12.5c-1.38 0-2.5 1.12-2.5 2.5s1.12 2.5 2.5 2.5 2.5-1.12 2.5-2.5-1.12-2.5-2.5-2.5zM12 13c-2.67 0-8 1.34-8 4v3h16v-3c0-2.66-5.33-4-8-4z"/></svg>
                    Accessibility
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M15 7.5V2H9v5.5l3 3 3-3zM7.5 9H2v6h5.5l3-3-3-3zM9 16.5V22h6v-5.5l-3-3-3 3zM16.5 9l-3 3 3 3H22V9h-5.5z"/></svg>
                    Controller
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="8" stroke="#ff4b2b" stroke-width="2" fill="none"/><circle cx="12" cy="12" r="3" fill="#ff4b2b"/></svg>
                    Game Recording
                </a>
                <a class="menu-item">
                    <svg viewBox="0 0 24 24"><path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3z"/><path d="M17 11c0 2.76-2.24 5-5 5s-5-2.24-5-5H5c0 3.53 2.61 6.43 6 6.92V21h2v-3.08c3.39-.49 6-3.39 6-6.92h-2z"/></svg>
                    Voice
                </a>
            </div>
        </div>

        <!-- Content -->
        <div class="profile-content">
            <h1 class="section-title">ACCOUNT SETTINGS</h1>
            <div class="user-card">
                <div class="info-row">
                    <span class="info-label">Account Name</span>
                    <span class="info-value"><span id="lblAccountName" runat="server">Not logged in</span></span>
                </div>
                <div class="info-row">
                    <span class="info-label">Email Address</span>
                    <span class="info-value"><span id="lblEmail" runat="server">admin@gamestore.local</span></span>
                </div>
                <div class="info-row">
                    <span class="info-label">Wallet Balance</span>
                    <span class="info-value" style="color: #5cbf1b;">₹1,450.00</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Account Security</span>
                    <span class="info-value" style="color: #1a9fff;">Enabled (Steam Guard)</span>
                </div>
                
                <button type="button" class="btn-edit">CHANGE PASSWORD</button>
                <button type="button" class="btn-edit" style="margin-left: 10px;">MANAGE STEAM GUARD</button>
            </div>
        </div>
    </div>
</asp:Content>
