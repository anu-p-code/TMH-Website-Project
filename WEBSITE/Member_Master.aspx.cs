using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Data.OleDb;
using System.Net;
using System.Net.Mail;
using System.Net.Sockets;
using System.Drawing;
using System.Text;
using System.Collections;
using System.Web.Security;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using Microsoft.VisualBasic;
using System.Data.Odbc;
using System.Web.UI.HtmlControls;
using System.Globalization;
using System.Web.Configuration;


namespace WEBSITE
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void Button2_Click(object sender, EventArgs e)
        {
            //validation_1
            if (TextBox1.Text.Trim() == "")
            {
                lbl_error.Text = "Please enter employee code";
                return;
            }
            if (TextBox2.Text.Trim() == "")
            {
                lbl_error.Text = "Please enter member name";
                return;
            }
            if (TextBox3.Text.Trim() == "")
            {
                lbl_error.Text = "Please enter member designation";
                return;
            }
            if (DropDownList1.Text.Trim() == "")
            {
                lbl_error.Text = "Please enter member type";
                return;
            }
            if (FileUpload1.HasFile)
            {
                lbl_error.Text = "Please upload signature";
                return;
            }
            string connectionString = ConfigurationManager.ConnectionStrings["tmhappConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("M_Master", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@MemberEmpCode", TextBox1.Text);                        //@{parameter} to make connection
                cmd.Parameters.AddWithValue("@MemberName", TextBox2.Text);
                cmd.Parameters.AddWithValue("@MemberDesignation", TextBox3.Text);
                cmd.Parameters.AddWithValue("@MemberType", DropDownList1.SelectedItem.Text);// Fixed parameter name
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                    lbl_error.Text = "Member details added succesfully";
            }
        }
        protected void Button3_Click(object sender, EventArgs e)
        {
            //validation_2
            TextBox1.Text = "";//clear TextBoxes
            TextBox2.Text = "";
            TextBox3.Text = "";

            DropDownList1.SelectedIndex = 0;//Reset DropDownList

            FileUpload1.Attributes.Clear();//Clear FileUpload

            lbl_error.Text = "Data has been cleared";//Error Message
        }
    }
}