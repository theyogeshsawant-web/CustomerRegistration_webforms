using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CustomerReg
{
    public partial class frmCustomerRegister : System.Web.UI.Page
    {
        CustomerRegEntities db = new CustomerRegEntities();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InitializeAddressTable();
            }
        }

        private void InitializeAddressTable()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("Address");
            dt.Columns.Add("City");
            dt.Columns.Add("Pincode");
            dt.Columns.Add("State");
            dt.Columns.Add("Country");

            ViewState["AddressList"] = dt;
        }

        protected void btnAddAddress_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = (DataTable)ViewState["AddressList"];

                DataRow dr = dt.NewRow();
                dr["Address"] = txtaddress.Text.Trim().ToUpper();
                dr["City"] = txtCity.Text.Trim().ToUpper();
                dr["Pincode"] = txtPincode.Text.Trim().ToUpper();
                dr["State"] = txtState.Text.Trim().ToUpper();
                dr["Country"] = txtCountry.Text.Trim().ToUpper();
                dt.Rows.Add(dr);

                ViewState["AddressList"] = dt;
                gvAddresses.DataSource = dt;
                gvAddresses.DataBind();

                ClearControl();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error adding address: " + ex.Message + "');</script>");
            }
        }

        private void ClearControl()
        {
            txtaddress.Text = txtCity.Text = txtPincode.Text = txtState.Text = txtCountry.Text = "";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                CustomerRegister cust = new CustomerRegister();
                {
                    cust.CustomerID = Guid.NewGuid().ToString().Substring(0, 8);
                    cust.FirstName = txtfirstname.Text.Trim().ToUpper();
                    cust.LastName = txtlastName.Text.Trim().ToUpper();
                    cust.DateofBirth = Convert.ToDateTime(txtDOB.Text);
                    cust.Gender = ddlGender.SelectedValue;
                };
                DataTable dt = (DataTable)ViewState["AddressList"];

                if (dt == null || dt.Rows.Count == 0)
                {
                    Response.Write("<script>alert('Please add at least one address.');</script>");
                    return;
                }

                foreach (DataRow row in dt.Rows)
                {
                    cust.CustomerDetails.Add(new CustomerDetail()
                    {
                        Address1 = row["Address"].ToString(),
                        City = row["City"].ToString(),
                        Pincode = row["Pincode"].ToString(),
                        State = row["State"].ToString(),
                        Country = row["Country"].ToString()
                    });
                }


                db.CustomerRegisters.Add(cust);
                db.SaveChanges();

                Response.Write("<script>alert('Customer Registered Successfully! ID: " + cust.CustId + "');</script>");
                ResetForm();
            }
            catch (Exception ex)
            {
                string inner = ex.InnerException != null ? ex.InnerException.Message : "";
                Response.Write("<script>alert('Error: " + ex.Message + " " + inner + "');</script>");
            }
        }

        protected void gvAddresses_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            DataTable dt = (DataTable)ViewState["AddressList"];
            dt.Rows[e.RowIndex].Delete();
            dt.AcceptChanges();
            ViewState["AddressList"] = dt;
            BindGridFromViewState();
        }

        private void BindGridFromViewState()
        {
            if (ViewState["AddressList"] != null)
            {
                gvAddresses.DataSource = (DataTable)ViewState["AddressList"];
                gvAddresses.DataBind();
            }
        }
        // --- EDIT EVENT ---
        protected void gvAddresses_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvAddresses.EditIndex = e.NewEditIndex;
            BindGridFromViewState();
        }
        // --- UPDATE EVENT ---
        protected void gvAddresses_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            DataTable dt = (DataTable)ViewState["AddressList"];
            GridViewRow row = gvAddresses.Rows[e.RowIndex];
            string updatedAddress = ((TextBox)row.FindControl("editAddress")).Text.ToUpper();
            string updatedCity = ((TextBox)row.FindControl("editCity")).Text.ToUpper();
            string updatedPincode = ((TextBox)row.FindControl("editPincode")).Text;
            string updatedState = ((TextBox)row.FindControl("editState")).Text.ToUpper();
            string updatedCountry = ((TextBox)row.FindControl("editCountry")).Text.ToUpper();

            // Update the DataTable
            dt.Rows[e.RowIndex]["Address"] = updatedAddress;
            dt.Rows[e.RowIndex]["City"] = updatedCity;
            dt.Rows[e.RowIndex]["Pincode"] = updatedPincode;
            dt.Rows[e.RowIndex]["State"] = updatedState;
            dt.Rows[e.RowIndex]["Country"] = updatedCountry;

            ViewState["AddressList"] = dt;
            gvAddresses.EditIndex = -1;
            BindGridFromViewState();

        }
        // --- CANCEL EVENT ---
        protected void gvAddresses_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvAddresses.EditIndex = -1;
            BindGridFromViewState();
        }

        protected void btnreset_Click(object sender, EventArgs e)
        {
            try
            {
                ResetForm();
            }
            catch (Exception)
            {
            }
        }

        private void ResetForm()
        {
           
            txtfirstname.Text = "";
            txtlastName.Text = "";
            txtDOB.Text = "";
            txtCustomerId.Text = "";

            // Reset Dropdown
            if (ddlGender.Items.Count > 0)
            {
                ddlGender.SelectedIndex = 0;
            }

            // Clear Address Entry Fields
            ClearControl();

            // Reset the Address Table in ViewState
            InitializeAddressTable();

            // Clear and Refresh the GridView
            gvAddresses.DataSource = null;
            gvAddresses.DataBind();
        }
    }
}