using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Library_Management_System
{
    public partial class adminpublishermanagement : System.Web.UI.Page
    {
        String strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            BindGrid();
        }

        protected void Button2_Click(object sender, EventArgs e)//add
        {

            if (CheckPublisherExist())
            {
                Response.Write("<script>alert('ID already exists')</script>");
            }
            else
            {
                AddPublisher();
            }
        }

        protected void Button3_Click(object sender, EventArgs e)//update
        {
            if (CheckPublisherExist())
            {
                Update();
            }
            else
            {
                Response.Write("<script>alert('Name Doesnt exist exists')</script>");
            }
        }

        protected void Button4_Click(object sender, EventArgs e)//delete
        {
            if (CheckPublisherExist())
            {
                Delete();
            }
            else
            {
                Response.Write("<script>alert('Name Doesnt exist exists')</script>");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)//go
        {
            GetPublisherByID();
        }

        //user define functions
        //1.
        void AddPublisher()
        {
            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("INSERT INTO publisher_master_tbl(publisher_id,publisher_name) values(@publisher_id,@publisher_name)", Con);
                cmd.Parameters.AddWithValue("@publisher_id", TextBox1.Text.Trim());
                cmd.Parameters.AddWithValue("@publisher_name", TextBox2.Text.Trim());
                cmd.ExecuteNonQuery();
                Con.Close();
                Response.Write("<script>alert('Added successfully')</script>");
                ClearForm();
                BindGrid();
            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
        }

        //2.
        bool CheckPublisherExist()
        {
            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("SELECT * FROM publisher_master_tbl WHERE publisher_id='" + TextBox1.Text.Trim() + "'", Con);
                SqlDataReader Reader = cmd.ExecuteReader();
                if (Reader.HasRows)
                {
                    return true;
                }
            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
            return false;
        }
        //3.
        void Delete()
        {
            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("DELETE FROM publisher_master_tbl WHERE publisher_id='" + TextBox1.Text.Trim() + "'", Con);
                cmd.ExecuteNonQuery();
                Con.Close();
                Response.Write("<script>alert('Deleted successfully')</script>");
                ClearForm();
                BindGrid();
            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
        }
        //4.
        void Update()
        {
            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("UPDATE publisher_master_tbl SET publisher_name=@publisher_name WHERE publisher_id='" + TextBox1.Text.Trim() + "'", Con);
                cmd.Parameters.AddWithValue("@publisher_name", TextBox2.Text.Trim());
                cmd.ExecuteNonQuery();
                Con.Close();
                Response.Write("<script>alert('Updated successfully')</script>");
                ClearForm();
                BindGrid();
            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
        }
        //5.
        void BindGrid()
        {
            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("SELECT*FROM publisher_master_tbl", Con);
                SqlDataReader dr = cmd.ExecuteReader();
                GridView1.DataSource = dr;
                GridView1.DataBind();
            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
        }
        //6.
        void GetPublisherByID()
        {
            try
            {
                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("SELECT * FROM publisher_master_tbl WHERE publisher_id='" + TextBox1.Text.Trim() + "'", Con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable table = new DataTable();
                da.Fill(table);
                if (table.Rows.Count >= 1)
                {
                    TextBox2.Text = table.Rows[0][1].ToString();
                }
                else
                {
                    Response.Write("<script>alert('Inavalid Publisher ID')</script>");
                }
            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
        }
        void ClearForm()
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
        }
    }
}