using System;

namespace Library_Management_System
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["role"] == null)
                {
                    LinkButton1.Visible = true; // user login button
                    LinkButton2.Visible = true; // user signup button 
                    LinkButton3.Visible = false;// logout button
                    LinkButton7.Visible = false;//hello user button

                    LinkButton6.Visible = true; // admin login button
                    LinkButton11.Visible = false; // author management button 
                    LinkButton12.Visible = false;// publisher management button
                    LinkButton8.Visible = false;//book inventory button
                    LinkButton9.Visible = false;//book issuing button
                    LinkButton10.Visible = false;//member management button
                }

                else if (Session["role"].Equals("user"))
                {
                    LinkButton1.Visible = false; // user login button
                    LinkButton2.Visible = false; // user signup button 
                    LinkButton3.Visible = true;// logout button
                    LinkButton7.Visible = true;//hello user button
                    LinkButton7.Text = "Hello " + Session["username"].ToString();

                    LinkButton6.Visible = true; // admin login button
                    LinkButton11.Visible = false; // author management button 
                    LinkButton12.Visible = false;// publisher management button
                    LinkButton8.Visible = false;//book inventory button
                    LinkButton9.Visible = false;//book issuing button
                    LinkButton10.Visible = false;//member management button
                }

                else if (Session["role"].Equals("admin"))
                {
                    LinkButton1.Visible = false; // user login button
                    LinkButton2.Visible = false; // user signup button 
                    LinkButton3.Visible = true;// logout button
                    LinkButton7.Visible = true;//hello user button
                    LinkButton7.Text = "Hello Admin";

                    LinkButton6.Visible = false; // admin login button
                    LinkButton11.Visible = true; // author management button 
                    LinkButton12.Visible = true;// publisher management button
                    LinkButton8.Visible = true;//book inventory button
                    LinkButton9.Visible = true;//book issuing button
                    LinkButton10.Visible = true;//member management button
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }

        }

        protected void LinkButton6_Click(object sender, EventArgs e) //admin login
        {
            Response.Redirect("adminlogin.aspx");
        }

        protected void LinkButton11_Click(object sender, EventArgs e) // author management
        {
            Response.Redirect("adminauthormanagement.aspx");
        }

        protected void LinkButton12_Click(object sender, EventArgs e) // publisher management
        {
            Response.Redirect("adminpublishermanagement.aspx");
        }

        protected void LinkButton8_Click(object sender, EventArgs e) // book inventory
        {
            Response.Redirect("adminbookinventory.aspx");
        }

        protected void LinkButton9_Click(object sender, EventArgs e) // book issuing
        {
            Response.Redirect("adminbookissuing.aspx");
        }

        protected void LinkButton10_Click(object sender, EventArgs e) // member management
        {
            Response.Redirect("adminmembermanagement.aspx");
        }

        protected void LinkButton1_Click(object sender, EventArgs e) // user login
        {
            Response.Redirect("userlogin.aspx");
        }

        protected void LinkButton2_Click(object sender, EventArgs e) // user signup
        {
            Response.Redirect("usersignup.aspx");
        }

        protected void LinkButton4_Click(object sender, EventArgs e) // view books
        {
            Response.Redirect("viewbooks.aspx");
        }

        protected void LinkButton3_Click(object sender, EventArgs e) // Homepage
        {
            Session.Clear();
            Response.Redirect("homepage.aspx");
        }

        protected void LinkButton7_Click(object sender, EventArgs e) // user profile
        {
            Response.Redirect("userprofile.aspx");
        }
    }
}