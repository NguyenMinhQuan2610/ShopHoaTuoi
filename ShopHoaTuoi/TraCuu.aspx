<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="TraCuu.aspx.cs" Inherits="ShopHoaTuoi.TraCuu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .search-container {
            text-align: center;
            margin: 20px 0;
            padding: 15px;
            background: #f9f9f9;
            border-radius: 5px;
        }

        .btn-search {
            background-color: #337ab7;
            color: white;
            border: none;
            padding: 6px 12px;
            cursor: pointer;
            border-radius: 4px;
        }

        .product-item {
            text-align: center;
            padding: 10px;
            border: 1px solid #ddd;
            margin: 5px;
        }

        .price {
            color: #a94442;
            font-weight: bold;
        }

        .btn-add {
            background-color: #5cb85c;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 3px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="search-container">
        Giá bán từ:
        <asp:TextBox ID="txtGiaTu" runat="server" Width="100px"></asp:TextBox>
        đến:
        <asp:TextBox ID="txtGiaDen" runat="server" Width="100px"></asp:TextBox>
        <asp:Button ID="btnTimKiem" runat="server" Text="Tìm kiếm" OnClick="btnTimKiem_Click" CssClass="btn-search" />

        <br />
        <asp:CompareValidator ID="cvGiaTu" runat="server" ControlToValidate="txtGiaTu" Operator="DataTypeCheck" Type="Double"
            ErrorMessage="Giá từ phải là số!" ForeColor="Red" Display="Dynamic">
        </asp:CompareValidator>
        <asp:CompareValidator ID="cvGiaDen" runat="server" ControlToValidate="txtGiaDen" Operator="DataTypeCheck" Type="Double"
            ErrorMessage="Giá đến phải là số!" ForeColor="Red" Display="Dynamic">
        </asp:CompareValidator>
    </div>

    <asp:DataList ID="dlHoa" runat="server" RepeatColumns="4" RepeatDirection="Horizontal" Width="100%">
        <itemtemplate>
            <div class="product-item">
                <img src='<%# "Image/" + Eval("Hinh") %>' style="width: 100%; max-width: 180px; height: 180px; object-fit: cover;" />
                <br />
                <asp:Label ID="lblTenHoa" runat="server" Text='<%# Eval("TenHoa") %>' Font-Bold="true"></asp:Label>
                <br />
                Giá bán: <span class="price"><%# Eval("Gia", "{0:#,##0}") %> đồng</span>
                <br />
                <br />
                <asp:Button ID="btnAddToCart" runat="server" Text="Add To Cart" CssClass="btn-add" />
            </div>
        </itemtemplate>
        <footertemplate>
            <asp:Label ID="Label1" Visible="<%# dlHoa.Items.Count == 0  %>" runat="server" Text="Không có dữ liệu" CssClass="text-danger font-weight-bold"></asp:Label>
        </footertemplate>
    </asp:DataList>
</asp:Content>
