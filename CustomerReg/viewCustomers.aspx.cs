using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CustomerReg
{
    public partial class viewCustomers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCustomerData();
            }
        }

        private void LoadCustomerData()
        {
            using (CustomerRegEntities db = new CustomerRegEntities())
            {
                // .Include is used to preload the address details (Eager Loading)
                var data = db.CustomerRegisters.Include("CustomerDetails").ToList();

                gvCustomerList.DataSource = data;
                gvCustomerList.DataBind();
            }
        }
    }
}