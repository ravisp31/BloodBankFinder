<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="BloodBankFinder.Login" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Donor Login</title>
    <link href="Style.css?v=10" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header"><h1>🩸 LifeSaver Blood Bank & Donor Finder</h1></div>
        <div class="navbar">
            <a href="Default.aspx">Find a Donor</a>
            <a href="Register.aspx">Register as Donor</a>
            <a href="Login.aspx">Donor Login</a>
        </div>

        <div class="container">
            <h2>Donor Login</h2>
            Email: <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box"></asp:TextBox>
            Password: <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-box"></asp:TextBox>
            
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-red" OnClick="btnLogin_Click" />
            &nbsp;&nbsp;
            <asp:LinkButton ID="lnkForgot" runat="server" OnClick="lnkForgot_Click" CausesValidation="false" ForeColor="#c0392b" Font-Bold="true">Forgot Password?</asp:LinkButton>
            
            <br /><br />
            <asp:Label ID="lblError" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label>
        </div>

        <!-- Forgot Password Pop-Up Modal -->
        <asp:Panel ID="pnlForgotModal" runat="server" Visible="false" CssClass="modal-overlay">
            <div class="modal-box" style="border-top-color:#c0392b; text-align:left;">
                <h3 class="modal-title" style="text-align:center;">🔑 Reset Donor Password</h3>
                <p class="modal-message" style="text-align:center;">Verify your registered Email and Mobile Number.</p>

                Registered Email:
                <asp:TextBox ID="txtResetEmail" runat="server" CssClass="input-box" placeholder="Enter registered email"></asp:TextBox>

                Registered Mobile Number:
                <asp:TextBox ID="txtResetPhone" runat="server" CssClass="input-box" placeholder="Enter registered mobile"></asp:TextBox>

                New Password:
                <asp:TextBox ID="txtNewPass" runat="server" TextMode="Password" CssClass="input-box" placeholder="Enter new password"></asp:TextBox>

                <div style="text-align:center; margin-top:15px;">
                    <asp:Button ID="btnResetPass" runat="server" Text="Reset Password" CssClass="btn-red" OnClick="btnResetPass_Click" />
                    &nbsp;
                    <asp:Button ID="btnCloseForgot" runat="server" Text="Cancel" CssClass="btn-red" BackColor="#555555" OnClick="btnCloseForgot_Click" CausesValidation="false" />
                </div>
                <br />
                <asp:Label ID="lblResetMsg" runat="server" Font-Bold="true"></asp:Label>
            </div>
        </asp:Panel>
    </form>
</body>
</html>