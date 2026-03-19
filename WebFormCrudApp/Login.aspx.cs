using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WebFormCrudApp
{
    public partial class Login : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["MyConection"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            //Session["user"] = "Welcome Bhavesh Bhavesh bhai ji";

            SqlConnection con = new SqlConnection(cs);

            string query = "select count(*) from Users where Email=@e and Password=@p";

            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@p", txtPassword.Text);

            con.Open();

            int result = (int)cmd.ExecuteScalar();

            con.Close();

            if (result > 0)
            {
                Session["user"] = txtEmail.Text;           //// session mai value store kiya hai student.cs page ke page load par recieve kiya hai. 

                 Response.Redirect("Student.aspx?id=101");  //// querry string mai hardcord value store kiya hai student.cs page ke page load par recieve kiya hai. 
               
                //string mail = txtEmail.Text;
                //Response.Redirect("Student.aspx?mail=" + Server.UrlEncode(mail));

            }
            else
            {
                Response.Write("<script>alert('Invalid Login')</script>");
            }


        }
    }
}