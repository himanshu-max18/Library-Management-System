<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="userprofile.aspx.cs" Inherits="Library_Management_System.userprofile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">

    $(document).ready(function () {
        $(".table").each(function () {
            var $this = $(this);
            var $thead = $("<thead></thead>").append($this.find("tr:first").clone());
            $this.find("tr:first").remove();
            $this.prepend($thead);
            $this.DataTable();
        });
    });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <div class="container-fluid">
     <div class="row">
         <div class="col-md-5">
             <div class="card">
                 <div class="card-body">
                     <div class="row">
                         <center>
                             <img src="Images/generaluser.png" width="100px" />
                         </center>
                     </div>
                     <div class="row">
                         <center>
                             <h4>Your Profile</h4>
                             <span>Account Status -</span>
                             <asp:Label EnableViewState="true" CssClass="badge rounded-pill text-bg-info" ID="Label1" runat="server" Text="Your Status"></asp:Label>
                         </center>
                     </div>
                     <div class="row">
                         <div class="col">
                         <hr />
                     </div>
                     </div>
                     <div class="row">
                         <div class="col-md-6">
                             <label>Full Name</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Full Name"></asp:TextBox>
                             </div>
                         </div>
                         <div class="col-md-6">
                             <label>Date of Birth</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="D.O.B" TextMode="Date"></asp:TextBox>
                             </div>
                         </div>
                     </div>

                     <div class="row">
                         <div class="col-md-6">
                             <label>Contact No.</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" placeholder="Contact No." TextMode="Phone"></asp:TextBox>
                             </div>
                         </div>
                         <div class="col-md-6">
                             <label>Email ID</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" placeholder="Enter your mail" TextMode="Email"></asp:TextBox>
                             </div>
                         </div>
                     </div>

                     <div class="row">
                         <div class="col-md-4">
                             <label>State</label>
                             <div class="form-group">
                                 <asp:DropDownList ID="DropDownList1" CssClass="form-control" runat="server">
                                     <asp:ListItem Text="Select" Value="Select" />
                                     <asp:ListItem Text="Delhi" Value="Delhi" />
                                     <asp:ListItem Text="Mumbai" Value="Mumbai" />
                                     <asp:ListItem Text="Uttarakhand" Value="Uttarakhand" />
                                     <asp:ListItem Text="Punjab" Value="Punjab" />
                                     <asp:ListItem Text="Assam" Value="Assam" />
                                 </asp:DropDownList>
                             </div>
                         </div>
                         <div class="col-md-4">
                             <label>City</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" placeholder="Enter your city name"></asp:TextBox>
                             </div>
                         </div>
                         <div class="col-md-4">
                             <label>Pin Code</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox6" runat="server" CssClass="form-control" placeholder="Enter your pin code" TextMode="Number"></asp:TextBox>
                             </div>
                         </div>
                     </div>

                     <div class="row">
                         <div class="col-md-8">
                             <label>Full Address</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox7" runat="server" CssClass="form-control" placeholder="Enter your Full address" TextMode="MultiLine"></asp:TextBox>
                             </div>
                         </div>
                     </div>

                     <div class="row">

                         <span class="badge rounded-pill text-bg-warning">Login Credentials</span>

                     </div>

                     <div class="row">
                         <div class="col-md-4">
                             <label>User ID</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox8" runat="server" CssClass="form-control" placeholder="User ID" ReadOnly="true" AutoComplete="username"></asp:TextBox>
                             </div>
                         </div>
                         <div class="col-md-4">
                             <label>Old Password</label>
                             <div class="form-group">
                                 <asp:TextBox ReadOnly="true" ID="TextBox9" runat="server" CssClass="form-control" placeholder="Password" AutoComplete="new-password"></asp:TextBox>
                             </div>
                         </div>

                         <div class="col-md-4">
                             <label>New Password</label>
                             <div class="form-group">
                                 <asp:TextBox ID="TextBox10" runat="server" CssClass="form-control" placeholder="Enter your new Password" TextMode="Password" AutoComplete="new-password"></asp:TextBox>
                             </div>
</div>

                     </div>


                     <div class="row"><br /></div>
                     <div class="row">
                         <div class="d-grid gap-2 col-6 mx-auto">
                             <asp:Button runat="server" ID="Button1" Text="Update" CssClass="btn btn-primary" OnClick="Button1_Click" />
                         </div>
                     </div>
                 </div>
             </div>
             <a href="homepage.aspx">< < Back to home</a>

         </div>

         <div class="col-md-7">

                          <div class="card">
                 <div class="card-body">
                     <div class="row">
                         <center>
                             <img src="Images/books1.png" width="100px" />
                         </center>
                     </div>
                     <div class="row">
                         <center>
                             <h4>Your Issued Books</h4>
                             <asp:Label CssClass="badge rounded-pill text-bg-info" ID="Label2" runat="server" Text="Your Books Info"></asp:Label>
                         </center>
                     </div>

                     <div class="row">
                         <div class="col">
                             <hr />
                         </div>
                     </div>
                     
                     <div class="row">
                         <div class="col">
                             <asp:GridView CssClass="table table-striped table-bordered " runat="server" ID="GridView1" OnRowDataBound="RowDataBound"></asp:GridView>
                         </div>
                     </div>

             </div>
            </div>
         </div>
     </div>
 </div>


</asp:Content>
