<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="BloodBankFinder.Dashboard" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Donor Dashboard</title>
    <link href="Style.css?v=10" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header"><h1>🩸 Donor Control Panel</h1></div>
        <div class="navbar">
            <a href="Default.aspx">Public Search</a>
            <a href="Dashboard.aspx">My Profile & Alerts</a>
        </div>

        <div class="container">
            <div style="display:flex; justify-content:space-between; align-items:center;">
                <h2>Welcome, <asp:Label ID="lblName" runat="server"></asp:Label></h2>
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-red" BackColor="#555555" OnClick="btnLogout_Click" CausesValidation="false" />
            </div>

            <h3>✏️ Update My Donor Details</h3>

            Full Name:
            <asp:TextBox ID="txtEditName" runat="server" CssClass="input-box"></asp:TextBox>

            Blood Group:
            <asp:DropDownList ID="ddlEditBG" runat="server" CssClass="input-box">
                <asp:ListItem>O+</asp:ListItem><asp:ListItem>O-</asp:ListItem>
                <asp:ListItem>A+</asp:ListItem><asp:ListItem>A-</asp:ListItem>
                <asp:ListItem>B+</asp:ListItem><asp:ListItem>B-</asp:ListItem>
                <asp:ListItem>AB+</asp:ListItem><asp:ListItem>AB-</asp:ListItem>
            </asp:DropDownList>

            City:
            <asp:DropDownList ID="ddlEditCity" runat="server" CssClass="input-box">
                <asp:ListItem>Chennai</asp:ListItem><asp:ListItem>Coimbatore</asp:ListItem><asp:ListItem>Nammakal</asp:ListItem><asp:ListItem>Villupuram</asp:ListItem>
                <asp:ListItem>Madurai</asp:ListItem><asp:ListItem>Trichy</asp:ListItem><asp:ListItem>Salem</asp:ListItem><asp:ListItem>Theni</asp:ListItem>
            </asp:DropDownList>

            Mobile Number:
            <asp:TextBox ID="txtEditPhone" runat="server" CssClass="input-box"></asp:TextBox>

            Availability Status:
            <asp:DropDownList ID="ddlEditStatus" runat="server" CssClass="input-box">
                <asp:ListItem>Available</asp:ListItem>
                <asp:ListItem>Not Available</asp:ListItem>
            </asp:DropDownList>

            <asp:Button ID="btnUpdate" runat="server" Text="Update Details" CssClass="btn-red" OnClick="btnUpdate_Click" />
            &nbsp;&nbsp;
            <asp:Button ID="btnDelete" runat="server" Text="Delete My Account" CssClass="btn-red" BackColor="#333333" 
                OnClientClick="return confirm('Are you sure you want to permanently delete your donor profile?');" 
                OnClick="btnDelete_Click" />

            <br /><br /><hr /><br />

            <h2>🚨 Active Emergency Blood Requests</h2>
            <asp:GridView ID="gvRequests" runat="server" AutoGenerateColumns="False" DataKeyNames="RequestID"
                OnRowDeleting="gvRequests_RowDeleting" CssClass="table-style" EmptyDataText="No active emergency requests right now.">
                <Columns>
                    <asp:BoundField DataField="PatientName" HeaderText="Patient Name" />
                    <asp:BoundField DataField="BloodGroup" HeaderText="Needed Blood Group" />
                    <asp:BoundField DataField="HospitalName" HeaderText="Hospital" />
                    <asp:BoundField DataField="City" HeaderText="City" />
                    <asp:BoundField DataField="ContactPhone" HeaderText="Contact Number" />
                    <asp:CommandField ShowDeleteButton="True" DeleteText="Mark Fulfilled" />
                </Columns>
            </asp:GridView>
        </div>

        <!-- Custom HTML Modal Pop-Up -->
        <asp:Panel ID="pnlDashPopup" runat="server" Visible="false" CssClass="modal-overlay">
            <div class="modal-box">
                <div class="modal-icon">✅</div>
                <h3 class="modal-title"><asp:Label ID="lblDashTitle" runat="server"></asp:Label></h3>
                <p class="modal-message"><asp:Label ID="lblDashMsg" runat="server"></asp:Label></p>
                <asp:Button ID="btnDashOk" runat="server" Text="OK" CssClass="btn-red" OnClick="btnDashOk_Click" />
            </div>
        </asp:Panel>
    </form>
</body>
</html>