<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WebFormsApp.Register" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Join GameStore
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-container {
            max-width: 500px;
            margin: 50px auto;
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
            margin-top: 20px;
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
            margin-top: 25px;
            color: var(--text-muted);
            font-size: 14px;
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
            margin-bottom: 20px;
            border-radius: 4px;
            font-weight: bold;
        }

        .msg-success {
            background-color: rgba(76, 209, 55, 0.1);
            color: #4cd137;
            padding: 15px;
            border-left: 4px solid #4cd137;
            margin-bottom: 20px;
            border-radius: 4px;
            font-weight: bold;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-container">
        <h2 class="auth-title">Create Account</h2>
        
        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="msg-error">
            <asp:Literal ID="litError" runat="server"></asp:Literal>
        </asp:Panel>

        <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="msg-success">
            <asp:Literal ID="litSuccess" runat="server"></asp:Literal>
        </asp:Panel>

        <div class="form-group">
            <label>Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Choose a username"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="gamer@example.com"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
        </div>
        
        <div class="form-group">
            <label>Confirm Password</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
        </div>

        <asp:Button ID="btnRegister" runat="server" Text="Register Now" CssClass="btn-auth" OnClick="btnRegister_Click" />

        <div class="auth-footer">
            Already have an account? <a href="Login.aspx" class="auth-link">Login securely here</a>.
        </div>
    </div>
</asp:Content>
