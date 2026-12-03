<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="BloodBankFinder.Default" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Blood Bank & Emergency Donor Finder</title>
    
    <link href="Style.css?v=10" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>🩸 LifeSaver Blood Bank & Donor Finder</h1>
            <p>Connecting Patients with Verified Local Blood Donors in Minutes</p>
        </div>

        <div class="navbar">
            <a href="Default.aspx">Find a Donor</a>
            <a href="Register.aspx">Register as Donor</a>
            <a href="Login.aspx">Donor Login</a>
        </div>

        <div class="container">
            <h2>🔍 Search Available Blood Donors</h2>
            
            Blood Group:
            <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="input-box">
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

            <asp:Button ID="btnSearch" runat="server" Text="Search Donors" CssClass="btn-red" OnClick="btnSearch_Click" />

            <asp:GridView ID="gvDonors" runat="server" AutoGenerateColumns="False" CssClass="table-style" EmptyDataText="No available donors found for this blood group and city.">
                <Columns>
                    <asp:BoundField DataField="FullName" HeaderText="Donor Name" />
                    <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
                    <asp:BoundField DataField="City" HeaderText="City" />
                    <asp:BoundField DataField="Phone" HeaderText="Contact Number" />
                    <asp:BoundField DataField="IsAvailable" HeaderText="Status" />
                </Columns>
            </asp:GridView>

            <br /><hr /><br />

            <h2>🚨 Post an Emergency Blood Request</h2>
            Patient Name:
            <asp:TextBox ID="txtPatient" runat="server" CssClass="input-box" placeholder="Enter patient name"></asp:TextBox>

            Required Blood Group:
            <asp:DropDownList ID="ddlReqBlood" runat="server" CssClass="input-box">
                <asp:ListItem>O+</asp:ListItem><asp:ListItem>O-</asp:ListItem>
                <asp:ListItem>A+</asp:ListItem><asp:ListItem>B+</asp:ListItem>
                <asp:ListItem>AB+</asp:ListItem>
            </asp:DropDownList>

            Hospital Name:
            <asp:TextBox ID="txtHospital" runat="server" CssClass="input-box" placeholder="e.g., Apollo Hospital"></asp:TextBox>

            City:
            <asp:DropDownList ID="ddlReqCity" runat="server" CssClass="input-box">
                <asp:ListItem>Chennai</asp:ListItem><asp:ListItem>Coimbatore</asp:ListItem>
                <asp:ListItem>Madurai</asp:ListItem><asp:ListItem>Trichy</asp:ListItem>
            </asp:DropDownList>

            Attender Contact Number:
            <asp:TextBox ID="txtContact" runat="server" CssClass="input-box" placeholder="Enter mobile number"></asp:TextBox>

            <asp:Button ID="btnPostRequest" runat="server" Text="Post Emergency Alert" CssClass="btn-red" OnClick="btnPostRequest_Click" />
        </div>

        <!-- Custom HTML Modal Pop-Up for Emergency Request -->
        <asp:Panel ID="pnlAlertModal" runat="server" Visible="false" CssClass="modal-overlay">
            <div class="modal-box" style="border-top-color:#c0392b;">
                <div class="modal-icon">🚨</div>
                <h3 class="modal-title">Emergency Alert Posted!</h3>
                <p class="modal-message">Your urgent blood requirement is now visible to all logged-in donors.</p>
                <asp:Button ID="btnCloseModal" runat="server" Text="OK" CssClass="btn-red" OnClick="btnCloseModal_Click" />
            </div>
        </asp:Panel>

        <div class="footer">Blood Bank & Emergency Donor Finder | Save Lives</div>
    </form>
</body>
</html>