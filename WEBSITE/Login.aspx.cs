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
    public partial class Login : System.Web.UI.Page
    {
        string mycon = ConfigurationManager.ConnectionStrings["tmhappConnectionString"].ConnectionString;
        public SqlConnection SQLcon;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                TextBox2.TextMode = TextBoxMode.Password;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (TextBox1.Text.Trim() == "")
            {
                lbl_error.Text = "Please enter user ID / employee code";
            }
            if (TextBox2.Text.Trim() == "")
            {
                lbl_error.Text = "Please enter password";
            }
            lbl_error.Text = "";
            Get_Login_Details();

            // Response.Redirect("Home.aspx");
        }


        private void Get_Login_Details()
        {
            SqlConnection con = new SqlConnection(mycon);
            SqlCommand cmd = new SqlCommand("Login",con);
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@EmpCode",TextBox1.Text.Trim());
            cmd.Parameters.AddWithValue("@Password",TextBox2.Text.Trim());

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                string username = ds.Tables[0].Rows[0]["EmpCode"].ToString();
                string password = ds.Tables[0].Rows[0]["Password"].ToString();

                if (password.Trim() != TextBox2.Text.Trim())
                {
                    lbl_error.Text = "Please enter correct password";
                }
                else if (password.Trim() == TextBox2.Text.Trim() && username.Trim() == TextBox1.Text.Trim())
                {
                    Session["user"] = TextBox1.Text.Trim();
                    //Session [role] = role.Trim();
                    Response.Redirect("Home.aspx");
                }
            }
            else
            {
                lbl_error.Text = "User is not authorized";
            }
        }

    }
}

    
