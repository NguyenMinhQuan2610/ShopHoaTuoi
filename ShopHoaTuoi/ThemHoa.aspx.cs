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
    public partial class ThemHoa : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["HoaTuoiDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLoai();
                txtNgayCapNhat.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        private void LoadLoai()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Loai", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlLoai.DataSource = dt;
                ddlLoai.DataTextField = "TenLoai";
                ddlLoai.DataValueField = "MaLoai";
                ddlLoai.DataBind();
            }
        }

        protected void btnThem_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string tenFile = "";
                if (fUpload.HasFile)
                {
                    tenFile = fUpload.FileName;
                    fUpload.SaveAs(Server.MapPath("~/Image/") + tenFile);
                }

                using (SqlConnection conn = new SqlConnection(strConn))
                {
                    string sql = "INSERT INTO Hoa(TenHoa, Gia, Hinh, MaLoai, NgayDang, SoLuotXem) " +
                                 "VALUES(@ten, @gia, @hinh, @maloai, @ngaydang, 0)";

                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@ten", txtTenHoa.Text);
                    cmd.Parameters.AddWithValue("@gia", txtGia.Text);
                    cmd.Parameters.AddWithValue("@hinh", tenFile);
                    cmd.Parameters.AddWithValue("@maloai", ddlLoai.SelectedValue);
                    cmd.Parameters.AddWithValue("@ngaydang", txtNgayCapNhat.Text);

                    conn.Open();
                    int kq = cmd.ExecuteNonQuery();
                    if (kq > 0)
                        lblMsg.Text = "Thêm hoa thành công!";
                    else
                        lblMsg.Text = "Thêm hoa thất bại!";
                }
            }
        }
    }
}