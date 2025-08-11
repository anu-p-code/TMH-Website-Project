<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WEBSITE.WebForm3" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
        .image{
            text-align:center;
            width: 1526px;
            Height:320px;
        }
        .heading{
            Height:36px;
            width:100%;
            background-color:#073d89;
            color:white;
        }
    </style>
    <hr style="background-color:white; border:none;"/>
    <div class="heading">
        <asp:label ID="Label1" runat="server" Text="Home Page" Font-Bold="True" Font-Size="X-Large"></asp:label>
    </div>
        <br />
     <asp:Label ID="Label2" runat="server" Text="Welcome - Admin" Font-Size="Large" Font-Bold="True"></asp:Label>
    <div class="image">
        <asp:Image ID="Image1" runat="server"  ImageUrl="~/image/tmh.jpg" Height="309px" Width="434px"  />
    </div>
</asp:Content>

