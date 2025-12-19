<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemHoa.aspx.cs" Inherits="ShopHoaTuoi.ThemHoa" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2 style="text-align:center">THÊM MỚI HOA</h2>
    <div style="width: 500px; margin: 0 auto; border: 1px solid #ccc; padding: 20px;">
        <table style="width: 100%;">
            <tr>
                <td>Danh mục loại:</td>
                <td>
                    <asp:DropDownList ID="ddlLoai" runat="server" Width="200px"></asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td>Tên hoa:</td>
                <td>
                    <asp:TextBox ID="txtTenHoa" runat="server" Width="200px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTen" runat="server" ControlToValidate="txtTenHoa" ErrorMessage="Tên hoa không được để trống" ForeColor="Red">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td>Giá bán:</td>
                <td>
                    <asp:TextBox ID="txtGia" runat="server" Width="200px"></asp:TextBox>
                    <asp:CompareValidator ID="cvGia" runat="server" ControlToValidate="txtGia" Operator="DataTypeCheck" Type="Double" ErrorMessage="Giá phải là số" ForeColor="Red">*</asp:CompareValidator>
                </td>
            </tr>
            <tr>
                <td>Ngày cập nhật:</td>
                <td>
                    <asp:TextBox ID="txtNgayCapNhat" runat="server" TextMode="Date" Width="200px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>Hình ảnh:</td>
                <td>
                    <asp:FileUpload ID="fUpload" runat="server" />
                </td>
            </tr>
            <tr>
                <td colspan="2" style="text-align: center; padding-top: 15px;">
                    <asp:Button ID="btnThem" runat="server" Text="Thêm mới" OnClick="btnThem_Click" CssClass="btn-add" />
                </td>
            </tr>
        </table>
        <asp:ValidationSummary ID="vsError" runat="server" ForeColor="Red" />
        <asp:Label ID="lblMsg" runat="server" ForeColor="Blue"></asp:Label>
    </div>
</asp:Content>