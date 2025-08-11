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
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindMemberNames();
            }
        }
        private void BindMemberNames()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["tmhappConnectionString"].ConnectionString;
            string myquery = "SELECT MemberName FROM [tmhapp].[dbo].[Member_Mst]";
            SqlConnection con = new SqlConnection(connectionString);
            SqlCommand cmd = new SqlCommand(myquery, con);

            con.Open();

            SqlDataReader reader = cmd.ExecuteReader();

            if (reader.HasRows)
            {
                DropDownList5.DataSource = reader;
                DropDownList5.DataTextField = "MemberName";
                DropDownList5.DataBind();

                DropDownList5.Items.Insert(0, new ListItem("Select Member", "0"));
            }
            else
            {
                lbl_error1.Text = "No member found";
            }

            con.Close();
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            // Validation-1
            if (TextBox5.Text.Trim() == "")
            {
                lbl_error1.Text = "Please enter note no";
                return;
            }
            if (DropDownList5.SelectedIndex == 0)
            {
                lbl_error1.Text = "Please select member name";
                return;
            }

            // Database connection
            string connectionString = ConfigurationManager.ConnectionStrings["tmhappConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // Step 1: Save NoteNo and MemberName into Member_Details table
                SqlCommand cmd = new SqlCommand("M_Details", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@NoteNo", TextBox5.Text);
                cmd.Parameters.AddWithValue("@MemberName", DropDownList5.SelectedItem.Text);

                con.Open();
                cmd.ExecuteNonQuery();

                // Step 2: Fill the other textboxes after saving

                // NoteNo (TextBox1)
                TextBox1.Text = TextBox5.Text;

                // Employee Code (TextBox2)
                SqlCommand cmdEmpCode = new SqlCommand("SELECT TOP 1 EmpCode FROM [tmhapp].[dbo].[User] ORDER BY srno DESC", con);
                object empCode = cmdEmpCode.ExecuteScalar();
                if (empCode != null)
                {
                    TextBox2.Text = empCode.ToString();
                }

                // Designation (TextBox3)
                SqlCommand cmdDesig = new SqlCommand("SELECT TOP 1 MemberDesignation FROM [tmhapp].[dbo].[Member_Mst] ORDER BY srno DESC", con);
                object designation = cmdDesig.ExecuteScalar();
                if (designation != null)
                {
                    TextBox3.Text = designation.ToString();
                }

                // Member Name (TextBox4)
                SqlCommand cmdName = new SqlCommand("SELECT TOP 1 MemberName FROM [tmhapp].[dbo].[Member_Details] ORDER BY srno DESC", con);
                object memberName = cmdName.ExecuteScalar();
                if (memberName != null)
                {
                    TextBox4.Text = memberName.ToString();
                }

                con.Close();

                lbl_error1.Text = "Member details saved and textboxes filled.";
            }
        }
        protected void Button5_Click(object sender, EventArgs e)
        {
            // Clearing Data-1
            TextBox5.Text = ""; //clear TextBoxes

            DropDownList5.SelectedIndex = 0; //Reset DropDownList

            lbl_error1.Text = "Data has been cleared"; //Error Message
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            // Validation-2
            if (TextBox1.Text.Trim() == "")
            {
                lbl_error2.Text = "Please enter note no";
                return;
            }
            if (TextBox2.Text.Trim() == "")
            {
                lbl_error2.Text = "Please enter employee code";
                return;
            }
            if (TextBox3.Text.Trim() == "")
            {
                lbl_error2.Text = "Please enter employee designation";
                return;
            }
            if (TextBox4.Text.Trim() == "")
            {
                lbl_error2.Text = "Please enter employee name";
                return;
            }
            if (DropDownList1.Text.Trim() == "")
            {
                lbl_error2.Text = "Please select employee current unit";
                return;
            }
            if (DropDownList2.Text.Trim() == "")
            {
                lbl_error2.Text = "Please select employee request unit";
                return;
            }
            if (DropDownList3.Text.Trim() == "")
            {
                lbl_error2.Text = "Please select employee reservation category";
                return;
            }
            if (DropDownList4.Text.Trim() == "")
            {
                lbl_error2.Text = "Please enter your choice";
                return;
            }

            // Database connection-2
            string connectionString = ConfigurationManager.ConnectionStrings["tmhappConnectionString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
              SqlCommand cmd = new SqlCommand("Transfer_Request", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@NoteNo", TextBox1.Text);
                cmd.Parameters.AddWithValue("@EmpCode", TextBox2.Text);
                cmd.Parameters.AddWithValue("@EmpDesignation", TextBox3.Text);
                cmd.Parameters.AddWithValue("@EmpName", TextBox4.Text);
                cmd.Parameters.AddWithValue("@RequestUnit", DropDownList1.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@CurrentUnit", DropDownList2.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@Category", DropDownList3.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@RecommendYN", DropDownList4.SelectedItem.Text);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lbl_error2.Text = "Member details added successfully";
            }
        }

        protected void Button7_Click(object sender, EventArgs e)
        {
            // Clearing Data-2
            TextBox1.Text = ""; //clear TextBoxes
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";

            DropDownList1.SelectedIndex = 0; //Reset DropDownList
            DropDownList2.SelectedIndex = 0;
            DropDownList3.SelectedIndex = 0;
            DropDownList4.SelectedIndex = 0;

            lbl_error2.Text = "Data has been cleared"; //Error Message
        }
    }
}