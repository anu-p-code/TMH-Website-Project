<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Transfer_Request_Form.aspx.cs" Inherits="WEBSITE.WebForm2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
         .Container1 {
            margin: 0 auto;
            padding: 10px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            height: 208px;
            width: 923px;
        }
        .heading{
            Height:36px;
            width:100%;
            background-color:#073d89;
            color:white;
        }
         .Container2{
            margin: 0 auto;
            padding: 10px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            height: 530px;
            width: 928px;
         }

        .Container table, td {
            font-family: Arial, sans-serif;
            padding: 10px;
        }

        .button1, .button2 {
            width: 924px;
            height: 34px;
            text-align: center;
            margin-top: 0px;
        }

        .error1, .error2 {
            text-align: center;
            padding: 10px;
            width: 902px;
            height: 26px;
        }

        .auto-style1 {
            width: 460px;
        }
    </style>
                                                                  <%--Member_Details--%>
    <%-- Table 1 --%>
    <div class="Container1">
        <div class="heading">
            <asp:label ID="Label12" runat="server" Text="Member Details Page" Font-Bold="True" Font-Size="X-Large"></asp:label>
        </div>
        <table >
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label9" runat="server" Text="Enter Note No :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;">
                    <asp:TextBox ID="TextBox5" runat="server" Width="411px" Height="28px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label10" runat="server" Text="Select Member Name :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;">
                    <asp:DropDownList ID="DropDownList5" runat="server" Width="411px" Height="28px">
                    </asp:DropDownList>
                </td>
            </tr>
        </table>

        <%-- Button-1 --%>
        <div class="button1">
            <asp:Button ID="Button4" runat="server" Text="Save" Font-Bold="True" Font-Size="Large" BackColor="#FF9900" ForeColor="#666666" Height="30px" Width="89px" OnClick="Button4_Click"></asp:Button>
            <asp:Button ID="Button5" runat="server" Text="Cancel" Font-Bold="True" Font-Size="Large" BackColor="#FF9900" ForeColor="#666666" Height="30px" Width="89px" OnClick="Button5_Click"></asp:Button>
        </div>

        <%-- Error-1 --%>
        <div class="error1">
            <asp:Label ID="lbl_error1" runat="server" Font-Bold="True" ForeColor="Red" Font-Size="Medium"></asp:Label>
        </div>
    </div>
                                                                 <%--Transfer_Request_Form--%>
    <%-- Table 2 --%>
    <div class="Container2">
        <div class="heading">
            <asp:label ID="Label11" runat="server" Text="Transfer Request Form Page" Font-Bold="True" Font-Size="X-Large"></asp:label>
        </div>
        <table>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label1" runat="server" Text="Enter Note No :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;" class="auto-style7">
                    <asp:TextBox ID="TextBox1" runat="server" Width="411px"  Height="28px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label2" runat="server" Text="Enter Employee Code :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;" class="auto-style7">
                    <asp:TextBox ID="TextBox2" runat="server" Width="411px"  Height="28px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label3" runat="server" Text="Enter Employee Designation :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;" class="auto-style7">
                    <asp:TextBox ID="TextBox3" runat="server" Width="411px"  Height="28px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label4" runat="server" Text="Enter Employee Name :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;" class="auto-style7">
                    <asp:TextBox ID="TextBox4" runat="server" Width="411px"  Height="28px"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label5" runat="server" Text="Enter Employee Current Unit :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;" class="auto-style7">
                    <asp:DropDownList ID="DropDownList1" runat="server" Width="411px"  Height="28px">
                        <asp:ListItem>Select Current Unit</asp:ListItem>
                        <asp:ListItem>TATA MEMORIAL HOSPITAL</asp:ListItem>
                        <asp:ListItem>BARC HOSPITAL</asp:ListItem>
                        <asp:ListItem>WADALA HOSPITAL</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label6" runat="server" Text="Enter Employee Request Unit :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;" class="auto-style7">
                    <asp:DropDownList ID="DropDownList2" runat="server" Width="411px"  Height="28px">
                        <asp:ListItem>Select Request Unit</asp:ListItem>
                        <asp:ListItem>TATA MEMORIAL HOSPITAL</asp:ListItem>
                        <asp:ListItem>BARC HOSPITAL</asp:ListItem>
                        <asp:ListItem>WADALA HOSPITAL</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label7" runat="server" Text="Enter Employee Reservation Category :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;" class="auto-style7">
                    <asp:DropDownList ID="DropDownList3" runat="server" Width="411px"  Height="28px">
                        <asp:ListItem>General</asp:ListItem>
                        <asp:ListItem>OBC</asp:ListItem>
                        <asp:ListItem>SC</asp:ListItem>
                        <asp:ListItem>ST</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style1">
                    <asp:Label ID="Label8" runat="server" Text="Enter Employee Recommende / Not Recommade :" Font-Size="20px"></asp:Label>
                </td>
                <td style="text-align:left;" class="auto-style7">
                    <asp:DropDownList ID="DropDownList4" runat="server" Width="411px"  Height="28px">
                        <asp:ListItem>Recommended</asp:ListItem>
                        <asp:ListItem>Not Recommended</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
        </table>

          <%--Button-2--%> 
        <div class="button2">
            <asp:Button ID="Button6" runat="server" Text="Save" Font-Bold="True" Font-Size="Large" BackColor="#FF9900" ForeColor="#666666" Height="30px" Width="88px" OnClick="Button6_Click"></asp:Button>
            <asp:Button ID="Button7" runat="server" Text="Cancel" Font-Bold="True" Font-Size="Large" BackColor="#FF9900" ForeColor="#666666" Height="30px" Width="88px" OnClick="Button5_Click"></asp:Button>
        </div>

        <%--Error-2--%> 
        <div class="error2">
            <asp:Label ID="lbl_error2" runat="server" Font-Bold="True" ForeColor="Red" Font-Size="Medium"></asp:Label>
        </div>
    </div>
</asp:Content>

