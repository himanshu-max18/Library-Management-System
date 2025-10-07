using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Library_Management_System
{
    public partial class adminmembermanagement : System.Web.UI.Page
    {
        String strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            BindGrid();
        }

        protected void Button1_Click(object sender, EventArgs e) //go
        {

            if (CheckMemberExists())
            {
                GetUser();
            }
            else
            {
                ScriptManager.RegisterClientScriptBlock(this.Page, this.Page.GetType(), "myscr", "alert('Member Id Doesn't Exist');", true);
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e) //active
        {

            UpdateStatus("Active");
            BindGrid();
        }

        protected void LinkButton2_Click(object sender, EventArgs e) //pending
        {
            UpdateStatus("Pending");
            BindGrid();
        }

        protected void LinkButton3_Click1(object sender, EventArgs e) //Deactive
        {
            UpdateStatus("Deactive");
            BindGrid();
        }

        protected void Button2_Click(object sender, EventArgs e) //Delete User
        {
            if (CheckMemberExists())
            {
                DeleteMember();
                BindGrid();
            }
            else
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alertMessage", "alert('Member Id Doesn't Exist')", true);
            }
        }

        //user defined functions

        void BindGrid()
        {
            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("SELECT member_id AS Id,full_name AS Name,account_status As Status,contact_no As Contact,email AS Email,state As State,city AS City FROM member_master_tbl", Con);
                SqlDataReader dr = cmd.ExecuteReader();
                GridView1.DataSource = dr;
                GridView1.DataBind();
            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "') </script>"); }
        }

        void GetUser()
        {
            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("SELECT * FROM member_master_tbl WHERE member_id='" + TextBox1.Text.Trim() + "'", Con);
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.HasRows)
                {
                    while (dr.Read())
                    {
                        TextBox2.Text = dr.GetValue(0).ToString();
                        TextBox5.Text = dr.GetValue(1).ToString();
                        TextBox6.Text = dr.GetValue(2).ToString();
                        TextBox8.Text = dr.GetValue(3).ToString();
                        TextBox3.Text = dr.GetValue(4).ToString();
                        TextBox4.Text = dr.GetValue(5).ToString();
                        TextBox9.Text = dr.GetValue(6).ToString();
                        TextBox10.Text = dr.GetValue(7).ToString();
                        TextBox7.Text = dr.GetValue(10).ToString();
                    }
                }
            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
        }

        void UpdateStatus(String status)
        {

            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("UPDATE member_master_tbl SET account_status='" + status + "' WHERE member_id='" + TextBox1.Text.Trim() + "'", Con);
                cmd.ExecuteNonQuery();
                Con.Close();
                Response.Write("<script>alert('Updated Successfully')</script>");

            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
        }

        void DeleteMember()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("DELETE FROM member_master_tbl WHERE member_id='" + TextBox1.Text.Trim() + "'", con);
                cmd.ExecuteNonQuery();
                con.Close();
                Response.Write("<script>alert('Member Deleted Successfully')</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
        }

        bool CheckMemberExists()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("SELECT * FROM member_master_tbl WHERE member_id='" + TextBox1.Text.Trim() + "'", con);
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.HasRows)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
            return false;
        }

    }
}