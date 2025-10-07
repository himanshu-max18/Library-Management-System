<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminauthormanagement.aspx.cs" Inherits="Library_Management_System.adminauthormanagement" %>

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

    <div class="container">
        <div class="row">
            <div class="col-md-5">
                <div class="card">
                    <div class="card-body">

                        <div class="row">
                            <center>
                                <h4>Author Details</h4>
                            </center>
                        </div>
                        <div class="row">
                            <center>
                                <img src="Images/writer.png" width="100px" />
                            </center>
                        </div>
                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-5">
                                <label>Author ID</label>
                                <div class="form-group">
                                    <div class="input-group">
                                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="ID"></asp:TextBox>
                                        <asp:Button runat="server" ID="Button1" CssClass="btn btn-primary" Text="GO" OnClick="Button1_Click" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-7">
                                <label>Author Name</label>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Name of the Author"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-4">
                                <asp:Button runat="server" ID="Button2" CssClass="btn btn-success" Text="ADD" OnClick="Button2_Click" />
                            </div>
                            <div class="col-md-4">
                                <asp:Button runat="server" ID="Button3" CssClass="btn btn-warning" Text="UPDATE" OnClick="Button3_Click" />
                            </div>
                            <div class="col-md-4">
                                <asp:Button runat="server" ID="Button4" CssClass="btn btn-danger" Text="DELETE" OnClick="Button4_Click" />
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
                                <h4>Author List</h4>
                            </center>
                        </div>

                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <asp:GridView CssClass="table table-striped table-bordered " runat="server" ID="GridView1"></asp:GridView>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
