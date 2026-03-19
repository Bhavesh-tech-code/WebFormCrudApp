using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.EnterpriseServices;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormCrudApp
{
    public partial class Student : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["MyConection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] != null)
            {
                string id = Request.QueryString["id"];
                lblid.Text = id;

                //string mail = Request.QueryString["mail"];
                //lblmail.Text = mail;

                lblUserName.Text = Session["user"].ToString();

            }
            else
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                BindGrid();
                BindCountry();
                ddlState.Items.Insert(0, new ListItem("Select State", "0"));
            }
        }

        void BindGrid()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("sp_GetAllStudents", con);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvStudent.DataSource = dt;
                gvStudent.DataBind();
            }
        }

        void BindCountry()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("sp_GetCountries", con);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlCountry.DataSource = dt;
                ddlCountry.DataTextField = "CountryName";
                ddlCountry.DataValueField = "CountryId";
                ddlCountry.DataBind();
                ddlCountry.Items.Insert(0, new ListItem("Select Country", "0"));
            }
        }

        void BindState(int countryId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("sp_GetStatesByCountryId", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@CountryId", countryId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlState.DataSource = dt;
                ddlState.DataTextField = "StateName";
                ddlState.DataValueField = "StateId";
                ddlState.DataBind();
                ddlState.Items.Insert(0, new ListItem("Select State", "0"));
            }
        }

        protected void ddlCountry_SelectedIndexChanged(object sender, EventArgs e)
        {
            int cid = Convert.ToInt32(ddlCountry.SelectedValue);

            if (cid > 0)
                BindState(cid);
            else
            {
                ddlState.Items.Clear();
                ddlState.Items.Insert(0, new ListItem("Select State", "0"));
            }
        }

        void ClearForm()
        {
            txtName.Text = "";
            txtMobile.Text = "";
            RadioButton1.Checked = false;
            RadioButton2.Checked = false;
            chkActive.Checked = false;

            ddlCountry.SelectedIndex = 0;

            ddlState.Items.Clear();
            ddlState.Items.Insert(0, new ListItem("Select State", "0"));

            btnsave.Text = "Save Student";
            btnsave.CssClass = "btn btn-primary btn-save";

            ViewState["Studentdata"] = null;
        }

        protected void btnsave_Click(object sender, EventArgs e)
        {
            string sp = (btnsave.Text == "Update") ? "sp_UpdateStudent" : "sp_InsertStudent";

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(sp, con);
                cmd.CommandType = CommandType.StoredProcedure;

                if (btnsave.Text == "Update")
                    // cmd.Parameters.AddWithValue("@StudentId", ViewState["Studentdata"]);  // View state used 
                    cmd.Parameters.AddWithValue("@StudentId", hdnStudentId.Value);           //Hiden Field use 

                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text.Trim());
                cmd.Parameters.AddWithValue("@Gender", RadioButton1.Checked ? "M" : "F");
                cmd.Parameters.AddWithValue("@IsActive", chkActive.Checked);
                cmd.Parameters.AddWithValue("@CountryId", ddlCountry.SelectedValue);
                cmd.Parameters.AddWithValue("@StateId", ddlState.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            ClearForm();
            BindGrid();
        }

        protected void gvStudent_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditRecord")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand("sp_GetStudentById", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@StudentId", id);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        DataRow r = dt.Rows[0];

                        txtName.Text = r["Name"].ToString();
                        txtMobile.Text = r["Mobile"].ToString();

                        RadioButton1.Checked = r["Gender"].ToString() == "M";
                        RadioButton2.Checked = r["Gender"].ToString() == "F";

                        chkActive.Checked = Convert.ToBoolean(r["IsActive"]);

                        ddlCountry.SelectedValue = r["CountryId"].ToString();
                        BindState(Convert.ToInt32(r["CountryId"]));
                        ddlState.SelectedValue = r["StateId"].ToString();

                        btnsave.Text = "Update";
                        btnsave.CssClass = "btn btn-warning btn-save";

                        // ViewState["Studentdata"] = id;   /// View state used 
                        hdnStudentId.Value = id.ToString();  //Hiden Field use 
                    }
                }
            }

            if (e.CommandName == "deleteRecord")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand("sp_DeleteStudent", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@StudentId", id);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                BindGrid();
            }
        }

        protected void gvStudent_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvStudent.PageIndex = e.NewPageIndex;
            BindGrid();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}