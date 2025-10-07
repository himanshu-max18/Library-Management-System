<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="viewbooks.aspx.cs" Inherits="Library_Management_System.viewbooks" %>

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

    <div class="container">

        <div class="row">
            <div class="col">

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
                                                                    <asp:Label Text='<%# Eval("no_of_pages") %>' ID="Label7" runat="server" Font-Bold="true"></asp:Label>                               |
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
                <a href="homepage.aspx">< < Back to Home</a>

            </div>
        </div>
    </div>


</asp:Content>
