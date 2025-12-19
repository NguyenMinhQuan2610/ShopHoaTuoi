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
    public partial class XemHoa : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HoaTuoiDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLoaiHoa();
                LoadHoa(1);
            }
        }
        private void LoadLoaiHoa()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT * FROM Loai";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlLoaiHoa.DataSource = dt;
                ddlLoaiHoa.DataTextField = "TenLoai";
                ddlLoaiHoa.DataValueField = "MaLoai";
                ddlLoaiHoa.DataBind();
            }
        }

        private void LoadHoa(int maLoai)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT * FROM Hoa WHERE MaLoai = @maLoai";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@maLoai", maLoai);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                dlHoa.DataSource = dt;
                dlHoa.DataBind();
            }
        }

        protected void ddlLoaiHoa_SelectedIndexChanged(object sender, EventArgs e)
        {
            int maLoai = int.Parse(ddlLoaiHoa.SelectedValue);
            LoadHoa(maLoai);
        }
    }
}