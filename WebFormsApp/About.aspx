<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="WebFormsApp.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    About Us
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div>
        <h2>About This Application</h2>
        <p>This is a second page properly linked to the same Master Page.</p>
        <p>You can see that the header and footer remain consistent across pages!</p>
        <br />
        <a href="Default.aspx" style="color: #3498db; text-decoration: none; font-weight: bold;">>&lt; Back to Home</a>
    </div>
</asp:Content>
