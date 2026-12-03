<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="BloodBankFinder.Register" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Donor Registration</title>
    <link href="Style.css?v=10" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header"><h1> LifeSaver Blood Bank & Donor Finder</h1></div>
        <div class="navbar">
            <a href="Default.aspx">Find a Donor</a>
            <a href="Register.aspx">Register as Donor</a>
            <a href="Login.aspx">Donor Login</a>
        </div>

        <div class="container">
            <h2>Register as a Blood Donor</h2>
            Full Name: <asp:TextBox ID="txtName" runat="server" CssClass="input-box" Required="true"></asp:TextBox>
            Blood Group:
            <asp:DropDownList ID="ddlBG" runat="server" CssClass="input-box">
                <asp:ListItem>O+</asp:ListItem><asp:ListItem>O-</asp:ListItem>
                <asp:ListItem>A+</asp:ListItem><asp:ListItem>A-</asp:ListItem>
                <asp:ListItem>B+</asp:ListItem><asp:ListItem>B-</asp:ListItem>
                <asp:ListItem>AB+</asp:ListItem><asp:ListItem>AB-</asp:ListItem>
            </asp:DropDownList>
            City:
            <asp:DropDownList ID="ddlCity" runat="server" CssClass="input-box">
                <asp:ListItem>Chennai</asp:ListItem><asp:ListItem>Coimbatore</asp:ListItem><asp:ListItem>Nammakal</asp:ListItem><asp:ListItem>Villupuram</asp:ListItem>
                <asp:ListItem>Madurai</asp:ListItem><asp:ListItem>Trichy</asp:ListItem><asp:ListItem>Salem</asp:ListItem><asp:ListItem>Theni</asp:ListItem>
            </asp:DropDownList>
            Mobile Number: <asp:TextBox ID="txtPhone" runat="server" CssClass="input-box" Required="true"></asp:TextBox>
            Email: <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="input-box" Required="true"></asp:TextBox>
            Password: <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-box" Required="true"></asp:TextBox>

            <asp:Button ID="btnRegister" runat="server" Text="Register Now" CssClass="btn-red" OnClick="btnRegister_Click" />
            <br /><br />
            <asp:Panel ID="pnlPopup" runat="server" Visible="false" CssClass="modal-overlay">
            <div class="modal-box">
                <div class="modal-icon"></div>
                <h3 class="modal-title"><asp:Label ID="lblPopupTitle" runat="server" Text="Registration Successful!"></asp:Label></h3>
                <p class="modal-message"><asp:Label ID="lblPopupMsg" runat="server" Text="Thank you for registering as a blood donor. Click below to log in."></asp:Label></p>
                <asp:Button ID="btnPopupOk" runat="server" Text="Proceed to Login" CssClass="btn-red" OnClick="btnPopupOk_Click" CausesValidation="false" UseSubmitBehavior="false"/>
            </div>
        </asp:Panel>
            
        </div>
    </form>
</body>
</html>