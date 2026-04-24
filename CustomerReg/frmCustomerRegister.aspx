<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmCustomerRegister.aspx.cs" Inherits="CustomerReg.frmCustomerRegister" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Customer Registration</title>

    <style>
    body { font-family: Segoe UI, sans-serif; background: #f4f7f6; padding: 20px; }
    .container { max-width: 800px; margin: auto; background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    h2, h3 { color: #333; border-bottom: 2px solid #eee; padding-bottom: 10px; }
    .form-group { margin-bottom: 15px; }
    label { display: block; font-weight: bold; margin-bottom: 5px; }
    input[type="text"], input[type="date"], select, textarea { width: 100%; padding: 8px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
    .btn { padding: 10px 20px; cursor: pointer; border-radius: 4px; border: none; }
    .btn-primary { background: #007bff; color: white; }
    .btn-add { background: #28a745; color: white; margin-top: 10px; }
    .address-section { background: #fafafa; border: 1px dashed #ccc; padding: 15px; margin-top: 20px; }
    .grid-view { width: 100%; margin-top: 15px; border-collapse: collapse; }
    .grid-view th, .grid-view td { border: 1px solid #ddd; padding: 8px; text-align: left; }
    .upper-case {text-transform: uppercase;}
</style>

</head>
    
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2>Customer Registration</h2>

            <div class="form-group">
                <label >Customer ID : </label>
                <asp:TextBox runat="server" ID="txtCustomerId" ReadOnly="true" BackColor="#eeeeee"></asp:TextBox>
            </div>

            <div style="display: flex; gap:20px;">
                <div class="form-group" style="flex: 1;">
                    <label> First Name: </label>
                    <asp:TextBox id="txtfirstname" CssClass="upper-case" runat="server"></asp:TextBox>


                </div>
                  <div class="form-group" style="flex: 1;">
      <label> Last Name: </label>
      <asp:TextBox id="txtlastName" CssClass="upper-case" runat="server"></asp:TextBox>
  </div>

            </div>
            <div style="display: flex; gap: 20px;">
                <div class="form-group" style="flex: 1;">
                    <label>Date of Birth</label>
                    <asp:TextBox ID="txtDOB" runat="server" TextMode="Date"></asp:TextBox>
                </div>
                <div class="form-group" style="flex: 1;">
                    <label>Gender:</label>
                    <asp:DropDownList ID="ddlGender" runat="server">
                        <asp:ListItem Text="Select" Value="0"></asp:ListItem>
                        <asp:ListItem Text="Male" Value="M"></asp:ListItem>
                        <asp:ListItem Text="Female" Value="F"></asp:ListItem>
                        <asp:ListItem Text="Other" Value="O"></asp:ListItem>
                    </asp:DropDownList>


                </div>

            </div>
            <div class="address-section">
                <h3>Address Details (Multiple)</h3>
                <div class="form-group">
                    <label>Street Address:</label>
                    <asp:TextBox ID="txtaddress" runat="server" CssClass="upper-case" TextMode="MultiLine" Rows="2"></asp:TextBox>
                </div>
                <div style="display: flex; gap: 10px;">
                    <asp:TextBox ID="txtCity" runat="server" CssClass="upper-case" placeholder="City"></asp:TextBox>
                    <asp:TextBox ID="txtPincode" runat="server" CssClass="upper-case" placeholder="Pincode"></asp:TextBox>
                    <asp:TextBox ID="txtState" runat="server" CssClass="upper-case" placeholder="State"></asp:TextBox>
                    <asp:TextBox ID="txtCountry" runat="server" CssClass="upper-case" placeholder="Country"></asp:TextBox>
                    
                </div>
                <asp:Button ID="btnAddAddress" runat="server" Text="Add to List" CssClass="btn btn-add" OnClick="btnAddAddress_Click" />

                <asp:GridView ID="gvAddresses" runat="server" CssClass="grid-view" AutoGenerateColumns="false" OnRowDeleting="gvAddresses_RowDeleting"
                    OnRowEditing="gvAddresses_RowEditing" OnRowUpdating="gvAddresses_RowUpdating" OnRowCancelingEdit="gvAddresses_RowCancelingEdit">
                    <Columns>
                        <asp:TemplateField HeaderText="Address">
                            <ItemTemplate><%# Eval("Address")%></ItemTemplate>
                            <EditItemTemplate >
                                <asp:TextBox ID="editaddress" runat="server" Text='<%# Bind("Address") %>' CssClass="upper-case"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField>
                            <ItemTemplate><%# Eval("City")%></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="editCity" runat="server" Text='<%# Bind("City") %>' CssClass="upper-case"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField>
                            <ItemTemplate> <%# Eval("Pincode") %> </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="editPincode" runat="server" Text='<%# Bind("Pincode") %>' CssClass="upper-case"></asp:TextBox>
                            </EditItemTemplate>
                        </asp:TemplateField>

                          <asp:TemplateField>
      <ItemTemplate> <%# Eval("State") %> </ItemTemplate>
      <EditItemTemplate>
          <asp:TextBox ID="editState" runat="server" Text='<%# Bind("State") %>' CssClass="upper-case"></asp:TextBox>
      </EditItemTemplate>
  </asp:TemplateField>

                                                <asp:TemplateField>
    <ItemTemplate> <%# Eval("Country") %> </ItemTemplate>
    <EditItemTemplate>
        <asp:TextBox ID="editCountry" runat="server" Text='<%# Bind("Country") %>' CssClass="upper-case"></asp:TextBox>
    </EditItemTemplate>
</asp:TemplateField>

                        <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" />    
                    </Columns>

                </asp:GridView>
            </div>
            <div style="margin-top: 30px; text-align: right;">
                <asp:Button ID="btnreset" runat="server" Text="Reset Form" CssClass="btn" BackColor="#6c757d" OnClick="btnreset_Click" ForeColor="White" CausesValidation="false"  />
                <asp:Button ID="btnSave" runat="server" Text="Submit Registration"  CssClass="btn btn-primary" OnClick="btnSave_Click" />
            </div>
        </div>
    </form>
</body>
</html>
