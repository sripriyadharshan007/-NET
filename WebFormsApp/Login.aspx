<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebFormsApp.Login" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Login
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-container {
            max-width: 450px;
            margin: 60px auto;
            background-color: var(--bg-panel);
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            border-top: 4px solid var(--accent);
        }

        .auth-title {
            text-align: center;
            font-size: 28px;
            font-weight: 800;
            color: var(--text-main);
            margin-bottom: 30px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group {
            margin-bottom: 25px;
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
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 8px rgba(0, 210, 255, 0.2);
        }

        .btn-auth {
            width: 100%;
            background-color: var(--accent);
            color: #121212;
            border: none;
            padding: 16px;
            border-radius: 4px;
            font-weight: 900;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.2s;
            margin-top: 10px;
            text-transform: uppercase;
            box-shadow: 0 4px 15px rgba(0, 210, 255, 0.2);
            letter-spacing: 1px;
        }

        .btn-auth:hover {
            background-color: var(--accent-hover);
            color: white;
            box-shadow: 0 4px 20px rgba(58, 123, 213, 0.5);
            transform: translateY(-2px);
        }

        .auth-footer {
            text-align: center;
            margin-top: 30px;
            color: var(--text-muted);
            font-size: 14px;
            border-top: 1px solid rgba(255,255,255,0.05);
            padding-top: 25px;
        }

        .auth-link {
            color: var(--accent);
            text-decoration: none;
            font-weight: bold;
        }

        .auth-link:hover {
            text-decoration: underline;
        }

        .msg-error {
            background-color: rgba(255, 71, 87, 0.1);
            color: #ff4757;
            padding: 15px;
            border-left: 4px solid #ff4757;
            margin-bottom: 25px;
            border-radius: 4px;
            font-weight: bold;
        }

        .db-info {
            background-color: rgba(255, 165, 0, 0.1);
            color: #e0e0e0;
            padding: 18px;
            border-left: 4px solid orange;
            margin-bottom: 25px;
            border-radius: 4px;
            font-size: 14px;
            line-height: 1.6;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-container">
        <h2 class="auth-title">Welcome Back</h2>
        
        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="msg-error">
            <asp:Literal ID="litError" runat="server"></asp:Literal>
        </asp:Panel>

        <div class="form-group">
            <label>Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Secure Sign In" CssClass="btn-auth" OnClick="btnLogin_Click" />

        <div class="auth-footer">
            New to GameStore? <a href="Register.aspx" class="auth-link">Create an account out of the box</a>.
        </div>
    </div>
</asp:Content>
