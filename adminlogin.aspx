<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminlogin.aspx.cs" Inherits="Library_Management_System.adminlogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div >
     <img src="Images/lb3.jpg" class="img-fluid"/>
 </div>
        <div class="container">
        <div class="row">
            <div class="col-md-6 mx-auto">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <center>
                                <img src="Images/adminuser.png" width="150px"/>
                            </center>
                        </div>
                        <div class="row">
                            <center>
                                <h3>Admin Login</h3>
                            </center>
                        </div>
                        <div class="row">
                             <hr />
                        </div>
                        <div class="row">
                            <label>Admin ID</label>
                            <div class="form-group">
                                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="admin ID"></asp:TextBox>
                            </div>
                            <label>Password</label>
                            <div class="form-group">
                                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="password" TextMode="Password"></asp:TextBox>
                            </div>
                            <div>
                                <br />
                            </div>
                            <div class="d-grid gap-2">
                                <asp:Button CssClass="btn btn-success btn-block" ID="Button1" runat="server" Text="Login" OnClick="Button1_Click" />
                        </div>
                            </div>
                    </div>  
                </div>
        <a href="homepage.aspx">< < Back to home</a>

            </div>
        </div>
    </div>

</asp:Content>
