<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="viewCustomers.aspx.cs" Inherits="CustomerReg.viewCustomers" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
       <div class="container">
    <h2>Registered Customers</h2>
    <asp:GridView ID="gvCustomerList" runat="server" CssClass="grid-view" AutoGenerateColumns="false" DataKeyNames="CustId">
        <Columns>
            <asp:BoundField DataField="CustomerID" HeaderText="Display ID" />
            <asp:BoundField DataField="FirstName" HeaderText="First Name" />
            <asp:BoundField DataField="LastName" HeaderText="Last Name" />
            <asp:BoundField DataField="DateofBirth" HeaderText="DOB" DataFormatString="{0:dd-MM-yyyy}" />
            <asp:BoundField DataField="Gender" HeaderText="Gender" />
            
            <asp:TemplateField HeaderText="Total Addresses">
                <ItemTemplate>
                    <%# Eval("CustomerDetails.Count") %>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</div>
    </form>
</body>
</html>
