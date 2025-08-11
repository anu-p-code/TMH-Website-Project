<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WEBSITE.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        .header {
            font-family: Arial, sans-serif;
            text-align:center;
            word-spacing:10px;
            line-height:1.3;
            color:#073d89;
            background-color:white;
        }
        .nav {
            font-family: Arial, sans-serif;
            background-color: #073d89;
            text-align: center;
            height: 31px;
            padding: 10px;
            color:white;
        }
        .nav a {
            margin: 0 15px;
            text-decoration: none;
            padding: 10px 20px;
            font-size: medium;
            color: white;
            border: none;
            display: inline-block;
        }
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
           height: 444px;
           width: 557px;       
        }
        .Container table, td{
            padding:10px;
        }
        .error{
            text-align:center;
            font-size:30px;
            height: 19px;
            width: 536px;
            margin-top: 14px;
        }
        .footer{
            font-family: Arial, sans-serif;
            text-align:center;
            color:white;
            padding:10px;
            width:100%;
            background-color:#073d89;
            height: 24px;
            margin-top: 0px;
        }
        .button{
           width: 557px;
           height: 32px; 
           text-align:center;
        }
        .error{
            text-align:center;
            padding:10px;
        }
        .auto-style11 {
            height: 30%;
            width: 200px;
        }
    </style>
</head>
<body style="height: 692px">
       <form id="form1" runat="server">
 
        <div>
            <div class="header">
                <h1 style="height: 116px">
                    <asp:Image ID="Image3" runat="server" ImageAlign="Left"  Height="117px" Width="147px" ImageUrl="~/image/lojo.jpeg" />
                    <asp:Image ID="Image2" runat="server" ImageAlign="Right" Height="117px" Width="147px" ImageUrl="~/image/tmh.jpg" />
                <asp:Label ID="Label1" runat="server" Text="Tata Memorial Centre" Font-Bold="True" Font-Size="XX-Large"></asp:Label>
                <br />
                <asp:Label ID="Label2" runat="server" Text="A Grant-in-Aid Institution Under Department of Atomic Energy, Goverment of India" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                <br />
                </h1>
            </div>

            <div class="nav">
                <asp:Label ID="label3" runat="server" Text="Login Form" Font-Bold="True" Font-Size="X-Large"></asp:Label>
            </div>
                
                <div class="Container">  
                    <div class="heading">                  
                        <asp:Label ID="label4" runat="server" Text="Login Page" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </div>
                    <table style="width: 100%; text-align:center; height: 319px;">                        
                        <tr>                       
                            <td class="auto-style11">
                                <asp:Label ID="Label5" runat="server" Text="User - ID : " Font-Size="20px"></asp:Label>
                            </td>
                            <td class="auto-style11">
                                <asp:TextBox ID="TextBox1" runat="server" Width="327px" Height="28px"></asp:TextBox>
                            </td>                           
                        </tr>
                        <tr>
                            <td class="auto-style11">
                                <asp:Label ID="Label6" runat="server" TextMode="Password" Text="Password : " Font-Size="20px"></asp:Label>
                            </td>
                            <td class="auto-style11">
                                <asp:TextBox ID="TextBox2" runat="server" Width="327px" Height="28px"></asp:TextBox>
                            </td>                           
                        </tr>
                    </table>

                     <div class="button">
                         <asp:Button ID="Button1" runat="server" Text="Login" Font-Bold="True" Font-Size="Large" BackColor="#FF9900" ForeColor="#666666" Height="30px" Width="88px" OnClick="Button1_Click"></asp:Button>
                         
                     </div> 
                    
                    <div class="error">
                        <asp:Label ID="lbl_error" runat="server" Font-Bold="True" ForeColor="Red" Font-Size="Large"></asp:Label>
                   </div>
              </div>          
        </div>
        <div class="footer">
            <asp:Label ID="Label7" runat="server" Text="TMH Website Created in 26 - March - 2025"></asp:Label>
        </div>
           </form>

</body>
</html>

