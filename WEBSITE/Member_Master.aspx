<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Member_Master.aspx.cs" Inherits="WEBSITE.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
            <style>
            .heading{
            Height:36px;
            width:100%;
            background-color:#073d89;
            color:white;
        }
        .Container {
            width:43%;
            margin:0 auto;
            padding:10px;
            background-color:white;
            border-radius:8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            height: 471px;
            width: 658px;
        }
        .Container table, td{
            font-family: Arial, sans-serif;
            padding:10px;
        }
        .button{
           width: 661px;
           height: 30px; 
           text-align:center;
        }
         .error{
            text-align:center;
            padding:10px;
            width: 641px;
            height: 28px;
        }
        .auto-style1 {
           Width:449px;
        }
    </style>

 <div class="Container">
    <div class="heading">
        <asp:label ID="Label6" runat="server" Text="Member Master Page" Font-Bold="True" Font-Size="X-Large"></asp:label>
    </div>
     <table style="width: 101%; height: 363px;">
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label1" runat="server" Text="Enter Employee Code :" Font-Size="20px"></asp:Label>
            </td>
            <td style="text-align:left;">
                <asp:TextBox ID="TextBox1" runat="server" Width="327px" Height="28px"></asp:TextBox>
            </td>  
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label2" runat="server" Text="Enter Member Name :" Font-Size="20px"></asp:Label>
            </td>
            <td style="text-align:left;">
                <asp:TextBox ID="TextBox2" runat="server" Width="327px" Height="28px"></asp:TextBox>
            </td>  
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label3" runat="server" Text="Enter Member Designation :" Font-Size="20px"></asp:Label>
            </td>
            <td style="text-align:left;">
                <asp:TextBox ID="TextBox3" runat="server" Width="327px" Height="28px"></asp:TextBox>
            </td>           
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label4" runat="server" Text="Enter Member Type :" Font-Size="20px"></asp:Label>
            </td>
            <td style="text-align:left;">
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" Width="336px" Height="38px">
                    <asp:ListItem>Select Member Type</asp:ListItem>
                    <asp:ListItem>Chairman</asp:ListItem>
                    <asp:ListItem>Secretary</asp:ListItem>
                    <asp:ListItem>Member</asp:ListItem>
                    <asp:ListItem>Coporate Memeber</asp:ListItem>
                </asp:DropDownList>
            </td>           
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label5" runat="server" Text="Upload Signature :" Font-Size="20px"></asp:Label>
            </td>
            <td style="text-align:left;">
                <asp:FileUpload ID="FileUpload1" runat="server" Width="327px" Height="28px"/>
            </td>            
        </tr>
        </table>
     <div class="button">
         <asp:Button ID="Button2" runat="server" Text="Save" Font-Bold="True" Font-Size="Large" BackColor="#FF9900" ForeColor="#666666" Height="30px" Width="88px" OnClick="Button2_Click"></asp:Button>
         <asp:Button ID="Button3" runat="server" Text="Cancel" Font-Bold="True" Font-Size="Large" BackColor="#FF9900" ForeColor="#666666" Height="30px" Width="88px" OnClick="Button3_Click"></asp:Button>
     </div>   
     <div class="error">
       <asp:Label ID="lbl_error" runat="server" Font-Bold="True" ForeColor="Red" Font-Size="Large"></asp:Label>
   </div>    
</div>
</asp:Content>

