<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminmembermanagement.aspx.cs" Inherits="Library_Management_System.adminmembermanagement" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <script type="text/javascript">
       $(document).ready(function () {
           console.log("jQuery version:", $.fn.jquery);
           console.log("DataTable available:", $.fn.DataTable ? "Yes" : "No");

           if ($.fn.DataTable) {
               $(".table").each(function () {
                   var $this = $(this);
                   var $thead = $("<thead></thead>").append($this.find("tr:first").clone());
                   $this.find("tr:first").remove();
                   $this.prepend($thead);
                   $this.DataTable();
               });
           }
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
                             <h4>Member Details</h4>
                         </center>
                     </div>
                     <div class="row">
                         <center>
                             <img src="Images/profile24.png" width="100px" />
                         </center>
                     </div>
                     <div class="row">
                         <div class="col">
                             <hr />
                         </div>
                     </div>

                     <div class="row">

                         <div class="col-md-3">
                             <label>Member ID</label>
                             <div class="form-group">
                                 <div class="input-group">
                                     <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="ID"></asp:TextBox>
                                     <asp:Button runat="server" ID="Button1" CssClass="btn btn-primary" Text="GO" OnClick="Button1_Click" />
                                 </div>
                             </div>
                         </div>

                         <div class="col-md-4">
                             <label>Full Name </label>
                             <div class="form-group">
                                 <asp:TextBox ReadOnly="true" ID="TextBox2" runat="server" CssClass="form-control" placeholder="Name"></asp:TextBox>
                             </div>
                         </div>

                         <div class="col-md-5">
                             <label>Account Status</label>
                             <div class="form-group">
                                 <div class="input-group">
                                     <asp:TextBox ReadOnly="true" ID="TextBox7" runat="server" CssClass="form-control me-1" placeholder="Status"></asp:TextBox>
                                     <asp:LinkButton runat="server" ID="LinkButton1" CssClass="btn btn-success me-1" OnClick="LinkButton1_Click"> <i class="fa-solid fa-circle-check"></i> </asp:LinkButton> 
                                     <asp:LinkButton runat="server" ID="LinkButton2" CssClass="btn btn-warning me-1" OnClick="LinkButton2_Click"> <i class="fa-solid fa-circle-pause"></i></asp:LinkButton>
                                     <asp:LinkButton runat="server" ID="LinkButton3" CssClass="btn btn-danger me-1" OnClick="LinkButton3_Click1"> <i class="fa-solid fa-circle-xmark"></i></asp:LinkButton>
                                 </div>
                             </div>
                         </div>
                     </div>

                     

                     <div class="row">
                         <div class="col-md-3">
                             <label>D.O.B</label>
                             <div class="form-group">
                                 <asp:TextBox ReadOnly="true" TextMode="Date" ID="TextBox5" runat="server" CssClass="form-control" placeholder="DOB"></asp:TextBox>
                             </div>
                         </div>

                         <div class="col-md-4">
                             <label>Contact No.</label>
                             <div class="form-group">
                                 <asp:TextBox ReadOnly="true" TextMode="Phone" ID="TextBox6" runat="server" CssClass="form-control" placeholder="Number"></asp:TextBox>
                             </div>
                         </div>

                         <div class="col-md-5">
                             <label>Email ID</label>
                             <div class="form-group">
                                 <asp:TextBox ReadOnly="true" TextMode="Email" ID="TextBox8" runat="server" CssClass="form-control" placeholder="email-ID"></asp:TextBox>
                             </div>
                         </div>
                        </div>

                     <div class="row">
                         <br />
                     </div>

                     <div class="row">
                         <div class="col-md-4">
                             <label>State</label>
                             <div class="form-group">
                                 <asp:TextBox ReadOnly="true" ID="TextBox3" runat="server" CssClass="form-control" placeholder="State"></asp:TextBox>
                             </div>
                         </div>

                         <div class="col-md-4">
                             <label>City</label>
                             <div class="form-group">
                                 <asp:TextBox ReadOnly="true" ID="TextBox4" runat="server" CssClass="form-control" placeholder="City"></asp:TextBox>
                             </div>
                         </div>
                         <div class="col-md-4">
                             <label>PinCode</label>
                             <div class="form-group">
                                 <asp:TextBox TextMode="Number" ReadOnly="true" ID="TextBox9" runat="server" CssClass="form-control" placeholder="Pincode"></asp:TextBox>
                             </div>
                         </div>
                     </div>

                     <div class="row">
                         <div class="col">
                             <label>Full Postal Address</label>
                             <asp:TextBox TextMode="MultiLine" ReadOnly="true" ID="TextBox10" runat="server" CssClass="form-control" placeholder="Full Address"></asp:TextBox>
                         </div>
                     </div>

                     <div class="row">
                         <br />
                     </div>

                     <div class="row">
                         <div class="col-md-6 mx-auto">
                             <asp:Button runat="server" ID="Button2" CssClass="btn btn-danger btn w-100" Text="Delete User" OnClick="Button2_Click" />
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
                             <h4>Member List</h4>
                         </center>
                     </div>

                     <div class="row">
                         <div class="col">
                             <hr />
                         </div>
                     </div>

                     <div class="row">
                         <div class="col">
                             <asp:GridView Class="table" runat="server" ID="GridView1"></asp:GridView>
                         </div>
                     </div>

                 </div>
             </div>
         </div>
     </div>
 </div>

    

</asp:Content>
