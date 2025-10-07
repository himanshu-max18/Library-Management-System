<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminbookinventory.aspx.cs" Inherits="Library_Management_System.adminbookinventory" %>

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

        function readURL(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#imgview').attr('src', e.target.result);
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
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
                                <h4>Book Details</h4>
                            </center>
                        </div>
                        <div class="row">
                            <center>
                                <img id="imgview" src="Images Inventory/stack books.png" width="100px" height="150px" />
                            </center>
                        </div>
                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <asp:FileUpload onchange="readURL(this);" runat="server" ID="FileUpload1" CssClass="form-control" />
                            </div>
                        </div>

                        <div class="row">

                            <div class="col-md-3">
                                <label>Book ID</label>
                                <div class="form-group">
                                    <div class="input-group">
                                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="ID"></asp:TextBox>
                                        <asp:Button runat="server" ID="Button1" CssClass="btn btn-primary" Text="GO" OnClick="Button1_Click" />
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-9">
                                <label>Book Name </label>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Book-Name"></asp:TextBox>
                                </div>
                            </div>


                        </div>



                        <div class="row">
                            <div class="col-md-4">
                                <label>Language</label>
                                <div class="form-group">
                                    <asp:DropDownList CssClass="form-control" ID="DropDownList1" runat="server">
                                        <asp:ListItem Text="English" Value="English" />
                                        <asp:ListItem Text="Hindi" Value="Hindi" />
                                        <asp:ListItem Text="Marathi" Value="Marathi" />
                                        <asp:ListItem Text="French" Value="French" />
                                        <asp:ListItem Text="German" Value="German" />
                                        <asp:ListItem Text="Urdu" Value="Urdu" />
                                    </asp:DropDownList>
                                </div>

                                <label>Publisher Name</label>
                                <div class="form-group">
                                    <asp:DropDownList CssClass="form-control" ID="DropDownList2" runat="server">
                                        <asp:ListItem Text="Publisher 1" Value="Publisher 1" />
                                        <asp:ListItem Text="Publisher 2" Value="Publisher 2" />
                                    </asp:DropDownList>
                                </div>

                            </div>

                            <div class="col-md-4">
                                <label>Author Name</label>
                                <div class="form-group">
                                    <asp:DropDownList CssClass="form-control" ID="DropDownList3" runat="server">
                                        
                                    </asp:DropDownList>
                                </div>

                                <label>Publish Date</label>
                                <div class="form-group">
                                    <asp:TextBox TextMode="Date" ID="TextBox5" runat="server" CssClass="form-control" placeholder="Date"></asp:TextBox>

                                </div>

                            </div>

                            <div class="col-md-4">
                                <label>Genre</label>
                                <div class="form-group">
                                    <asp:ListBox CssClass="form-control" ID="ListBox1" runat="server" SelectionMode="Multiple" Rows="4">
                                        <asp:ListItem Text="Adventure" Value="Adventure"></asp:ListItem>
                                        <asp:ListItem Text="Comic Book" Value="Comic Book"></asp:ListItem>
                                        <asp:ListItem Text="Self Help" Value="Self Help"></asp:ListItem>
                                        <asp:ListItem Text="Motivation" Value="Motivation"></asp:ListItem>
                                        <asp:ListItem Text="Healthy Living" Value="Healthy Living"></asp:ListItem>
                                        <asp:ListItem Text="Wellness" Value="Wellness"></asp:ListItem>
                                        <asp:ListItem Text="Crime" Value="Crime"></asp:ListItem>
                                        <asp:ListItem Text="Drama" Value="Drama"></asp:ListItem>
                                        <asp:ListItem Text="Fantasy" Value="Fantasy"></asp:ListItem>
                                        <asp:ListItem Text="Horror" Value="Horror"></asp:ListItem>
                                        <asp:ListItem Text="Poetry" Value="Poetry"></asp:ListItem>
                                        <asp:ListItem Text="Personal Development" Value="Personal Development"></asp:ListItem>
                                        <asp:ListItem Text="Romance" Value="Romance"></asp:ListItem>
                                        <asp:ListItem Text="Science Fiction" Value="Science Fiction"></asp:ListItem>
                                        <asp:ListItem Text="Suspense" Value="Suspense"></asp:ListItem>
                                    </asp:ListBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <br />
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <label>Edition</label>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" placeholder="Edition"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <label>Book Cost(Per Unit)</label>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" placeholder="Book Cost(Per Unit)" TextMode="Number"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Pages</label>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox9" runat="server" CssClass="form-control" placeholder="Pages" TextMode="Number"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <label>Actual Stock</label>
                                <div class="form-group">
                                    <asp:TextBox TextMode="Number" ID="TextBox6" runat="server" CssClass="form-control" placeholder="Number of books"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-4">
                                <label>Current Stock</label>
                                <div class="form-group">
                                    <asp:TextBox ReadOnly="true" ID="TextBox7" runat="server" CssClass="form-control" placeholder="Book Cost(Per Unit)" TextMode="Number"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <label>Issued Books</label>
                                <div class="form-group">
                                    <asp:TextBox ReadOnly="true" ID="TextBox8" runat="server" CssClass="form-control" placeholder="Books Issued" TextMode="Number"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <label>Book Description</label>
                                <asp:TextBox TextMode="MultiLine" ID="TextBox10" runat="server" CssClass="form-control" placeholder="Book Description"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row">
                            <br />
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <asp:Button runat="server" ID="Button3" CssClass="btn btn-success btn w-100" Text="Add" OnClick="Button3_Click" />
                            </div>
                            <div class="col-md-4">
                                <asp:Button runat="server" ID="Button4" CssClass="btn btn-primary btn w-100" Text="Update" OnClick="Button4_Click" />
                            </div>
                            <div class="col-md-4">
                                <asp:Button runat="server" ID="Button2" CssClass="btn btn-danger btn w-100" Text="Delete" OnClick="Button2_Click" />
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
                                <h4>Book Inventory List</h4>
                            </center>
                        </div>

                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <asp:SqlDataSource runat="server" ConnectionString="<%$ ConnectionStrings:elibraryDBConnectionString %>" SelectCommand="SELECT * FROM [book_master_table]" ID="ctl02"></asp:SqlDataSource>
                                <asp:GridView CssClass="table table-striped table-bordered" runat="server" ID="GridView1" DataSourceID="ctl02" AutoGenerateColumns="false">
                                    <Columns>
                                        <asp:BoundField DataField="book_id" HeaderText="ID" SortExpression="book_id" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <div class="container-fluid">
                                                    <div class="row">
                                                        <div class="col-lg-10">
                                                            <div class="row">
                                                                <div class="col-12">
                                                                    <asp:Label Text='<%# Eval("book_name") %>' ID="Label1" runat="server" Font-Bold="true" Font-Size="X-Large"></asp:Label>
                                                                </div>
                                                            </div>
                                                            <div class="row">
                                                                <div class="col-12">
                                                                    <span>Author - </span>
                                                                     <asp:Label Text='<%# Eval("author_name") %>' ID="Label2" runat="server" Font-Bold="true"></asp:Label> | 
                                                                    <span>Genre - </span>
                                                                     <asp:Label Text='<%# Eval("genre") %>' ID="Label3" runat="server" Font-Bold="true"></asp:Label> | 
                                                                    <span>Language - </span>
                                                                    <asp:Label Text='<%# Eval("language") %>' ID="Label4" runat="server" Font-Bold="true"></asp:Label> 
                                                                </div>
                                                            </div>
                                                            <div class="row">
                                                                <div class="col-12">
                                                                     <span>Publisher - </span>
                                                                       <asp:Label Text='<%# Eval("publisher_name") %>' ID="Label5" runat="server" Font-Bold="true"></asp:Label> | 
                                                                       <span>Publish Date - </span>
                                                                       <asp:Label Text='<%# Eval("publish_date") %>' ID="Label6" runat="server" Font-Bold="true"></asp:Label> | 
                                                                       <span>Pages - </span>
                                                                       <asp:Label Text='<%# Eval("no_of_pages") %>' ID="Label7" runat="server" Font-Bold="true"></asp:Label> |
                                                                    <span>Edition - </span>
                                                                    <asp:Label Text='<%# Eval("edition") %>' ID="Label8" runat="server" Font-Bold="true"></asp:Label>
                                                                </div>
                                                            </div>
                                                            <div class="row">
                                                                <div class="col-12">
                                                                    <span>Cost - </span>
                                                                     <asp:Label Text='<%# Eval("book_cost") %>' ID="Label9" runat="server" Font-Bold="true"></asp:Label> | 
                                                                     <span>Actual Stock - </span>
                                                                     <asp:Label Text='<%# Eval("actual_stock") %>' ID="Label10" runat="server" Font-Bold="true"></asp:Label> | 
                                                                     <span>Available - </span>
                                                                     <asp:Label Text='<%# Eval("current_stock") %>' ID="Label11" runat="server" Font-Bold="true"></asp:Label>
                                                                </div>
                                                            </div>
                                                            <div class="row">
                                                                <div class="col-12">
                                                                    <span>Description - </span>
                                                                    <asp:Label Text='<%# Eval("book_description") %>' ID="Label12" runat="server" Font-Bold="true"></asp:Label> 
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-lg-2">
                                                            <asp:Image CssClass="img-fluid p-2" ID="Image1" runat="server" ImageUrl='<%# Eval("book_img_link") %>' />
                                                        </div>
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>

                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
