using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI.WebControls;

namespace Library_Management_System
{
    public partial class adminbookinventory : System.Web.UI.Page
    {
        readonly string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        static string global_filepath;
        static int global_actual_stock, global_current_stock, global_issued_books;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                FillAuthorValues();
                FillPublisherValues();
            }
        }

        protected void Button3_Click(object sender, EventArgs e) //add
        {
            if (CheckBookExists())
            {
                Response.Write("<script>alert('Book already Exists try some other Book ID')</script>");
            }
            else
            {
                Add();
                ClearForm();
                GridView1.DataBind();
            }
        }

        protected void Button4_Click(object sender, EventArgs e) //update
        {
            if (CheckBookExists())
            {
                UpdateBookById();
                ClearForm();
            }
            else
            {
                Response.Write("<script>alert('Invalid Book ID')</script>");
            }
        }

        protected void Button2_Click(object sender, EventArgs e) //delete
        {
            if (CheckBookExists())
            {
                Delete();
                ClearForm();
            }
            else
            {
                Response.Write("<script>alert('Invalid Book ID')</script>");
            }
        }

        protected void Button1_Click(object sender, EventArgs e) //go
        {
            GetBookByID();
        }

        // User Define Functions

        void Delete()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("DELETE FROM book_master_table WHERE book_id='" + TextBox1.Text.Trim() + "'", con);
                cmd.ExecuteNonQuery();
                con.Close();
                GridView1.DataBind();
                Response.Write("<script>alert('Book Deleted Successfully')</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
        }

        void UpdateBookById()
        {
            try
            {

                int actual_stock = Convert.ToInt32(TextBox6.Text.Trim());
                int current_stock = Convert.ToInt32(TextBox7.Text.Trim());
                if (global_actual_stock == actual_stock)
                {
                }
                else
                {
                    if (actual_stock < global_issued_books)
                    {
                        Response.Write("<script>alert('Actual Stock value cannot be less than the Issued Books')</script>");
                        return;
                    }
                    else
                    {
                        current_stock = actual_stock - global_issued_books;
                        TextBox7.Text = "" + current_stock;
                    }
                }

                string genre = "";
                foreach (int i in ListBox1.GetSelectedIndices())
                {
                    genre = genre + ListBox1.Items[i] + ",";
                }
                if (!string.IsNullOrEmpty(genre))
                {
                    genre = genre.Remove(genre.Length - 1);
                }
                string filepath;
                string filename = Path.GetFileName(FileUpload1.PostedFile.FileName);
                if (string.IsNullOrEmpty(filename))
                {
                    if (!string.IsNullOrEmpty(global_filepath))
                    {
                        filepath = global_filepath;
                    }
                    else
                    {
                        filepath = "~/Images Inventory/stack books.png"; // fallback default
                    }
                }
                else
                {
                    FileUpload1.SaveAs(Server.MapPath("Images Inventory/" + filename));
                    filepath = "~/Images Inventory/" + filename;
                }

                SqlConnection Con = new SqlConnection(strcon);
                if (Con.State == ConnectionState.Closed)
                {
                    Con.Open();
                }
                SqlCommand cmd = new SqlCommand("UPDATE book_master_table SET book_name=@book_name,genre=@genre,author_name=@author_name,publisher_name=@publisher_name,publish_date=@publish_date, " +
    "language=@language,edition=@edition,book_cost=@book_cost,no_of_pages=@no_of_pages,book_description=@book_description,actual_stock=@actual_stock,current_stock=@current_stock,book_img_link=@book_img_link " +
    "WHERE book_id = '" + TextBox1.Text.Trim() + "'", Con);

                cmd.Parameters.AddWithValue("@book_name", TextBox2.Text.Trim());
                cmd.Parameters.AddWithValue("@genre", genre);
                cmd.Parameters.AddWithValue("@author_name", DropDownList3.SelectedItem.Value);
                cmd.Parameters.AddWithValue("@publisher_name", DropDownList2.SelectedItem.Value);
                cmd.Parameters.AddWithValue("@publish_date", TextBox5.Text.Trim());
                cmd.Parameters.AddWithValue("@language", DropDownList1.SelectedItem.Value);
                cmd.Parameters.AddWithValue("@edition", TextBox3.Text.Trim());
                cmd.Parameters.AddWithValue("@book_cost", TextBox4.Text.Trim());
                cmd.Parameters.AddWithValue("@no_of_pages", TextBox9.Text.Trim());
                cmd.Parameters.AddWithValue("@book_description", TextBox10.Text.Trim());
                cmd.Parameters.AddWithValue("@actual_stock", actual_stock.ToString());
                cmd.Parameters.AddWithValue("@current_stock", current_stock.ToString());
                cmd.Parameters.AddWithValue("@book_img_link", filepath);

                cmd.ExecuteNonQuery();
                Con.Close();
                GridView1.DataBind();
                Response.Write("<script>alert('Book Updated Successfully')</script>");

            }
            catch (Exception ex) { Response.Write("<script>alert('" + ex.Message + "')</script>"); }
        }

        void GetBookByID()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                string com = "SELECT * FROM [dbo].[book_master_table] WHERE book_id='" + TextBox1.Text.Trim() + "'";
                SqlDataAdapter adapter = new SqlDataAdapter(com, con);
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                if (dt.Rows.Count >= 1)
                {
                    TextBox2.Text = dt.Rows[0]["book_name"].ToString();
                    TextBox3.Text = dt.Rows[0]["edition"].ToString();
                    TextBox4.Text = dt.Rows[0]["book_cost"].ToString().Trim();
                    TextBox5.Text = dt.Rows[0]["publish_date"].ToString().Trim();
                    TextBox6.Text = dt.Rows[0]["actual_stock"].ToString().Trim();
                    TextBox9.Text = dt.Rows[0]["no_of_pages"].ToString().Trim();
                    TextBox10.Text = dt.Rows[0]["book_description"].ToString().Trim();
                    TextBox7.Text = dt.Rows[0]["current_stock"].ToString().Trim();
                    TextBox8.Text = "" + (Convert.ToInt32(dt.Rows[0]["actual_stock"].ToString().Trim()) - Convert.ToInt32(dt.Rows[0]["current_stock"].ToString().Trim()));
                    DropDownList1.SelectedValue = dt.Rows[0]["language"].ToString().Trim();
                    DropDownList2.SelectedValue = dt.Rows[0]["publisher_name"].ToString().Trim();
                    DropDownList3.SelectedValue = dt.Rows[0]["author_name"].ToString().Trim();
                    ListBox1.ClearSelection();
                    string[] genre = dt.Rows[0]["genre"].ToString().Trim().Split(',');
                    for (int i = 0; i < genre.Length; i++)
                    {
                        for (int j = 0; j < ListBox1.Items.Count; j++)
                        {
                            if (ListBox1.Items[j].ToString() == genre[i])
                            {
                                ListBox1.Items[j].Selected = true;
                            }
                        }
                    }

                    global_actual_stock = Convert.ToInt32(dt.Rows[0]["actual_stock"].ToString().Trim());
                    global_current_stock = Convert.ToInt32(dt.Rows[0]["current_stock"].ToString().Trim());
                    global_issued_books = global_actual_stock - global_current_stock;
                    global_filepath = dt.Rows[0]["book_img_link"].ToString().Trim();

                }
                else
                {
                    Response.Write("<script>alert('Invalid Book ID')</script>");
                }

            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
        }

        void FillAuthorValues()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                string com = "SELECT author_name FROM [dbo].[author_master_tbl]";
                SqlDataAdapter adapter = new SqlDataAdapter(com, con);
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                DropDownList3.DataSource = dt;
                DropDownList3.DataBind();
                DropDownList3.DataTextField = "author_name";
                DropDownList3.DataBind();

                DropDownList3.Items.Insert(0, new ListItem("Select Author", ""));
                con.Close();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
        }

        void FillPublisherValues()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                string com = "SELECT publisher_name FROM [dbo].[publisher_master_tbl]";
                SqlDataAdapter adapter = new SqlDataAdapter(com, con);
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                DropDownList2.DataSource = dt;
                DropDownList2.DataBind();
                DropDownList2.DataTextField = "publisher_name";
                DropDownList2.DataBind();

                DropDownList2.Items.Insert(0, new ListItem("Select Publisher", ""));
                con.Close();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }
        }

        bool CheckBookExists()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("SELECT * FROM book_master_table  WHERE book_id='" + TextBox1.Text.Trim() + "' OR book_name='" + TextBox2.Text.Trim() + "'", con);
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

        void Add()
        {
            try
            {
                string genre = "";
                foreach (int i in ListBox1.GetSelectedIndices())
                {
                    genre = genre + ListBox1.Items[i] + ",";
                }
                if (genre.Length > 0)
                { genre = genre.Remove(genre.Length - 1); }

                string filepath = "~/Images Inventory/stack books.png";
                string filename = Path.GetFileName(FileUpload1.PostedFile.FileName);
                if (!string.IsNullOrEmpty(filename))
                {
                    FileUpload1.SaveAs(Server.MapPath("Images Inventory/" + filename));
                    filepath = "~/Images Inventory/" + filename;
                }
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("INSERT INTO book_master_table(book_id,book_name,genre,author_name,publisher_name,publish_date," +
                    "language,edition,book_cost,no_of_pages,book_description,actual_stock,current_stock,book_img_link) values(@book_id,@book_name,@genre," +
                    "@author_name,@publisher_name,@publish_date,@language,@edition,@book_cost,@no_of_pages,@book_description,@actual_stock,@current_stock,@book_img_link) ", con);

                cmd.Parameters.AddWithValue("@book_id", TextBox1.Text.Trim());
                cmd.Parameters.AddWithValue("@book_name", TextBox2.Text.Trim());
                cmd.Parameters.AddWithValue("@genre", genre);
                cmd.Parameters.AddWithValue("@author_name", DropDownList3.SelectedItem.Value);
                cmd.Parameters.AddWithValue("@publisher_name", DropDownList2.SelectedItem.Value);
                cmd.Parameters.AddWithValue("@publish_date", TextBox5.Text.Trim());
                cmd.Parameters.AddWithValue("@language", DropDownList1.SelectedItem.Value);
                cmd.Parameters.AddWithValue("@edition", TextBox3.Text.Trim());
                cmd.Parameters.AddWithValue("@book_cost", TextBox4.Text.Trim());
                cmd.Parameters.AddWithValue("@no_of_pages", TextBox9.Text.Trim());
                cmd.Parameters.AddWithValue("@book_description", TextBox10.Text.Trim());
                cmd.Parameters.AddWithValue("@actual_stock", TextBox6.Text.Trim());
                cmd.Parameters.AddWithValue("@current_stock", TextBox6.Text.Trim());
                cmd.Parameters.AddWithValue("@book_img_link", filepath);

                cmd.ExecuteNonQuery();
                con.Close();
                Response.Write("<script>alert('Book Added Sucessfully')</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "')</script>");
            }

        }
        void ClearForm()
        {
            // Clear TextBoxes
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";
            TextBox6.Text = "";
            TextBox7.Text = "";
            TextBox8.Text = "";
            TextBox9.Text = "";
            TextBox10.Text = "";

            // Reset DropDownLists to default item (e.g., "Select Author" and "Select Publisher")
            DropDownList1.SelectedIndex = 0;
            DropDownList2.SelectedIndex = 0;
            DropDownList3.SelectedIndex = 0;

            // Clear ListBox selections
            foreach (ListItem item in ListBox1.Items)
            {
                item.Selected = false;
            }

            // Reset global variables if needed
            global_actual_stock = 0;
            global_current_stock = 0;
            global_issued_books = 0;
            global_filepath = "~/Images Inventory/stack books.png"; // or your default image path

            // Optional: Clear file upload control (just clears client-side selection)
            FileUpload1.Attributes.Clear();

            // Optional: Clear GridView or rebind if needed
            // GridView1.DataBind(); // Uncomment if you want to refresh data
        }

    }
}