using System;
using System.Data;
using System.Configuration;
using Npgsql;

namespace demo4
{
    public partial class datacontrols : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        protected void DataList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            // You can handle selection logic here if needed
        }

        void LoadData()
        {
            string conn = ConfigurationManager.ConnectionStrings["pgcon"].ConnectionString;

            using (NpgsqlConnection con = new NpgsqlConnection(conn))
            {
                string query = "SELECT * FROM students";
                NpgsqlDataAdapter da = new NpgsqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();

                DataList1.DataSource = dt;
                DataList1.DataBind();

                DropDownList1.DataSource = dt;
                DropDownList1.DataTextField = "department";
                DropDownList1.DataValueField = "id";
                DropDownList1.DataBind();

                ListBox1.DataSource = dt;
                ListBox1.DataTextField = "name";
                ListBox1.DataValueField = "id";
                ListBox1.DataBind();
            }
        }
    }
}