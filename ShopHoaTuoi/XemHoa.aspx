<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="XemHoa.aspx.cs" Inherits="ShopHoaTuoi.XemHoa" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .filter-section { margin: 20px 0; padding: 10px; border-bottom: 1px solid #eee; }
        .product-item { text-align: center; padding: 10px; margin-bottom: 20px; }
        .product-image { width: 200px; height: 200px; object-fit: cover; }
        .product-name { font-weight: bold; margin-top: 10px; display: block; }
        .product-price { color: brown; margin: 5px 0; display: block; }
        .btn-add { background-color: #5cb85c; color: white; border: none; padding: 5px 15px; cursor: pointer; border-radius: 3px; }
    </style>

    <div class="filter-section">
        Danh mục loại: 
        <asp:DropDownList ID="ddlLoaiHoa" runat="server" AutoPostBack="True" 
            OnSelectedIndexChanged="ddlLoaiHoa_SelectedIndexChanged" Width="200px">
        </asp:DropDownList>
    </div>

    <asp:DataList ID="dlHoa" runat="server" RepeatColumns="4" RepeatDirection="Horizontal" Width="100%">
        <ItemTemplate>
            <div class="product-item">
                <img src='<%# "Image/" + Eval("Hinh") %>' class="product-image" /><br />
                <asp:Label ID="lblTenHoa" runat="server" Text='<%# Eval("TenHoa") %>' CssClass="product-name"></asp:Label>
                <span class="product-price">Giá bán: <%# Eval("Gia", "{0:#,##0}") %> đồng</span>
                <asp:Button ID="btnAddToCart" runat="server" Text="Add To Cart" CssClass="btn-add" />
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>