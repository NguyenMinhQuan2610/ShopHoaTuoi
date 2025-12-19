<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="XemHoa.aspx.cs" Inherits="ShopHoaTuoi.XemHoa" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .filter-section {
            margin: 20px 0 30px 50px;
            font-size: 14px;
        }

        .filter-section select {
            padding: 3px;
            border: 1px solid #ccc;
            margin-left: 10px;
        }

        .product-item {
            text-align: center;
            padding: 10px;
            margin-bottom: 30px;
        }

        .product-image {
            width: 220px;
            height: 220px;
            object-fit: cover;
            border: 1px solid #f0f0f0;
            padding: 5px;
        }

        .product-name {
            color: #333;
            margin-top: 10px;
            display: block;
            font-size: 14px;
        }

        .product-price {
            color: #a94442;
            margin: 5px 0;
            display: block;
            font-size: 14px;
        }

        .btn-add {
            background-color: #5cb85c;
            color: white;
            border: none;
            padding: 6px 18px;
            cursor: pointer;
            border-radius: 4px;
            font-size: 13px;
        }

        .btn-add:hover {
            background-color: #4cae4c;
        }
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
                <span class="product-price">Giá bán <span style="font-weight:bold;"><%# Eval("Gia", "{0:#,##0}") %> đồng</span></span>
                <asp:Button ID="btnAddToCart" runat="server" Text="Add To Cart" CssClass="btn-add" />
            </div>
        </ItemTemplate>
        <FooterTemplate>
            <asp:Label ID="Label1" Visible=<%# dlHoa.Items.Count == 0  %> runat="server" Text="Không có dữ liệu" CssClass="text-danger font-weight-bold"></asp:Label>
        </FooterTemplate>
    </asp:DataList>
</asp:Content>