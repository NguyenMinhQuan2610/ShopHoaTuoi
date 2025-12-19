using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopHoaTuoi
{
    public partial class TraCuu : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HoaTuoiDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnTimKiem_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                double giaTu = 0;
                double giaDen = double.MaxValue;

                if (!string.IsNullOrEmpty(txtGiaTu.Text)) giaTu = double.Parse(txtGiaTu.Text);
                if (!string.IsNullOrEmpty(txtGiaDen.Text)) giaDen = double.Parse(txtGiaDen.Text);

                LoadData(giaTu, giaDen);
            }
        }

        private void LoadData(double tu, double den)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT * FROM Hoa WHERE Gia >= @tu AND Gia <= @den";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@tu", tu);
                cmd.Parameters.AddWithValue("@den", den);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                dlHoa.DataSource = dt;
                dlHoa.DataBind();

                if (dt.Rows.Count == 0)
                {
                    Response.Write("<script>alert('Không tìm thấy hoa trong tầm giá này!');</script>");
                }
            }
        }
    }
}