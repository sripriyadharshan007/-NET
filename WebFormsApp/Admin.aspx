<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="WebFormsApp.Admin" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    System Administration
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .admin-header {
            font-size: 28px;
            font-weight: 800;
            color: #ff4757;
            margin-bottom: 25px;
            border-bottom: 2px solid #ff4757;
            padding-bottom: 10px;
            text-transform: uppercase;
            display: flex;
            align-items: center;
        }

        .admin-panel {
            background-color: var(--bg-panel);
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.3);
            margin-bottom: 30px;
            border-top: 4px solid #ff4757;
        }

        .section-title {
            font-size: 20px;
            color: var(--text-main);
            margin-top: 0;
            margin-bottom: 20px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            padding-bottom: 10px;
        }

        /* Form Layout */
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
        }

        .form-group {
            flex: 1;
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
            padding: 12px 15px;
            background-color: #121212;
            border: 1px solid #333;
            border-radius: 4px;
            color: var(--text-main);
            box-sizing: border-box;
            transition: 0.2s;
        }

        .form-control:focus {
            outline: none;
            border-color: #ff4757;
        }

        .btn-action {
            background-color: #ff4757;
            color: white;
            border: none;
            padding: 14px 25px;
            border-radius: 4px;
            font-weight: 900;
            cursor: pointer;
            transition: all 0.2s;
            margin-top: 10px;
            text-transform: uppercase;
        }

        .btn-action:hover {
            background-color: #ff6b81;
            box-shadow: 0 0 10px rgba(255, 71, 87, 0.4);
            transform: translateY(-2px);
        }

        /* GridView Styling */
        .admin-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            color: var(--text-main);
        }

        .admin-grid th {
            background-color: #121212;
            padding: 15px;
            text-align: left;
            border-bottom: 2px solid #ff4757;
            color: var(--text-muted);
            font-weight: bold;
        }

        .admin-grid td {
            padding: 15px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
            background-color: var(--bg-panel);
            vertical-align: middle;
        }

        .admin-grid tr:hover td {
            background-color: rgba(255,255,255,0.02);
        }

        .admin-grid input[type="text"], .admin-grid input[type="number"] {
            width: 100%;
            padding: 8px;
            background-color: #121212;
            border: 1px solid #444;
            color: white;
            border-radius: 3px;
        }

        .grid-btn {
            background-color: #333;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 3px;
            cursor: pointer;
            margin-right: 5px;
            font-size: 13px;
            font-weight: bold;
            transition: 0.2s;
        }
        
        .grid-btn:hover { opacity: 0.8; }
        
        .grid-btn.edit { background-color: var(--accent); color: #121212; }
        .grid-btn.delete { background-color: transparent; border: 1px solid #ff4757; color: #ff4757; }
        .grid-btn.delete:hover { background-color: rgba(255, 71, 87, 0.2); }
        .grid-btn.update { background-color: #4cd137; color: #121212; }
        .grid-btn.cancel { background-color: transparent; color: var(--text-muted); border: 1px solid var(--text-muted); }

        .msg-panel {
            padding: 15px 20px;
            border-radius: 4px;
            margin-bottom: 25px;
            font-weight: bold;
        }
        
        .msg-success { 
            background-color: rgba(76, 209, 55, 0.1); 
            color: #4cd137; 
            border-left: 4px solid #4cd137; 
        }
        
        .msg-error { 
            background-color: rgba(255, 71, 87, 0.1); 
            color: #ff4757; 
            border-left: 4px solid #ff4757; 
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <h2 class="admin-header">🛡️ System Administration</h2>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="msg-panel msg-success">
        <asp:Literal ID="litMessage" runat="server"></asp:Literal>
    </asp:Panel>

    <!-- Add New Game Panel -->
    <div class="admin-panel">
        <h3 class="section-title">Register New Game into Catalog</h3>
        <div class="form-row">
            <div class="form-group">
                <label>Game Title</label>
                <asp:TextBox ID="txtAddTitle" runat="server" CssClass="form-control" placeholder="e.g. Final Fantasy XIV"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Genre</label>
                <asp:DropDownList ID="ddlAddGenre" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Action / Adventure" Value="Action / Adventure"></asp:ListItem>
                    <asp:ListItem Text="RPG" Value="RPG"></asp:ListItem>
                    <asp:ListItem Text="FPS / Shooter" Value="FPS / Shooter"></asp:ListItem>
                    <asp:ListItem Text="Strategy" Value="Strategy"></asp:ListItem>
                    <asp:ListItem Text="Indie" Value="Indie"></asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>
        <div class="form-row">
            <div class="form-group">
                <label>Base Price (Rs)</label>
                <asp:TextBox ID="txtAddPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" placeholder="59.99"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Discount (%)</label>
                <asp:TextBox ID="txtAddDiscount" runat="server" CssClass="form-control" TextMode="Number" min="0" max="100" placeholder="0"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Cover Image Source</label>
                <asp:TextBox ID="txtAddImg" runat="server" CssClass="form-control" placeholder="/images/placeholder.jpg"></asp:TextBox>
            </div>
        </div>
        <asp:Button ID="btnAddGame" runat="server" Text="➕ Add to Database" CssClass="btn-action" OnClick="btnAddGame_Click" />
    </div>

    <!-- Manage Existing Games Panel -->
    <div class="admin-panel">
        <h3 class="section-title">Manage Inventory & Active Discounts</h3>
        
        <asp:GridView ID="gvGames" runat="server" AutoGenerateColumns="False" DataKeyNames="Id" 
            CssClass="admin-grid" GridLines="None" 
            OnRowEditing="gvGames_RowEditing" 
            OnRowCancelingEdit="gvGames_RowCancelingEdit" 
            OnRowUpdating="gvGames_RowUpdating" 
            OnRowDeleting="gvGames_RowDeleting">
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />
                <asp:TemplateField HeaderText="Title">
                    <ItemTemplate><strong style="color:var(--text-main);"><%# Eval("Title") %></strong></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtGridTitle" runat="server" Text='<%# Bind("Title") %>'></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Genre">
                    <ItemTemplate><%# Eval("Genre") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtGridGenre" runat="server" Text='<%# Bind("Genre") %>'></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Price (Rs)">
                    <ItemTemplate><span style="color:#4cd137; font-weight:bold;"><%# Eval("Price", "{0:F2}") %></span></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtGridPrice" runat="server" Text='<%# Bind("Price") %>' TextMode="Number" step="0.01"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Discount (%)">
                    <ItemTemplate>
                        <span style='<%# Convert.ToInt32(Eval("Discount")) > 0 ? "color:orange; font-weight:bold; background:rgba(255,165,0,0.1); padding:2px 6px; border-radius:3px;" : "" %>'>
                            <%# Eval("Discount", "{0}%") %>
                        </span>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtGridDiscount" runat="server" Text='<%# Bind("Discount") %>' TextMode="Number" min="0" max="100"></asp:TextBox>
                    </EditItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="grid-btn edit" />
                        <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="grid-btn delete" OnClientClick="return confirm('PERMANENT ACTION: Are you sure you want to delete this game record entirely?');" />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:Button ID="btnUpdate" runat="server" CommandName="Update" Text="Save" CssClass="grid-btn update" />
                        <asp:Button ID="btnCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="grid-btn cancel" />
                    </EditItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

</asp:Content>
