<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="adminbookissuing.aspx.cs" Inherits="Library_Management_System.adminbookissuing" %>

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
                                <h4>Book Issuing</h4>
                            </center>
                        </div>
                        <div class="row">
                            <center>
                                <img src="Images/books.png" width="6.25rem" />
                            </center>
                        </div>
                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6">
                                <label>Member ID </label>
                                <div class="form-group">
                                    <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="member ID"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label>Book ID</label>
                                <div class="form-group">
                                    <div class="input-group">
                                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="ID"></asp:TextBox>
                                        <asp:Button runat="server" ID="Button1" CssClass="btn btn-dark" Text="GO" OnClick="Button1_Click" />
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <label>Member Name </label>
                                <div class="form-group">
                                    <asp:TextBox ReadOnly="true" ID="TextBox3" runat="server" CssClass="form-control" placeholder="member name"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label>Book Name </label>
                                <div class="form-group">
                                    <asp:TextBox ReadOnly="true" ID="TextBox4" runat="server" CssClass="form-control" placeholder="book name"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <label>Issuing Date </label>
                                <div class="form-group">
                                    <asp:TextBox TextMode="Date" ID="TextBox5" runat="server" CssClass="form-control" placeholder="Start date"></asp:TextBox>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <label>Due Date </label>
                                <div class="form-group">
                                    <asp:TextBox TextMode="Date" ID="TextBox6" runat="server" CssClass="form-control" placeholder="End Date"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <br />
                        </div>

                        <div class="row">
                            <div class="col-md-6">
                                <asp:Button runat="server" ID="Button2" CssClass="btn btn-primary btn w-100" Text="Issue" OnClick="Button2_Click" />
                            </div>
                            
                            <div class="col-md-6">
                                <asp:Button runat="server" ID="Button4" CssClass="btn btn-success btn w-100" Text="Return" OnClick="Button4_Click" />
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
                                <h4>Issued book List List</h4>
                            </center>
                        </div>

                        <div class="row">
                            <div class="col">
                                <hr />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col">
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString='<%$ ConnectionStrings:elibraryDBConnectionString %>' SelectCommand="SELECT * FROM [book_issue_tbl]"></asp:SqlDataSource>
                                <asp:GridView CssClass="table " runat="server" ID="GridView1" AutoGenerateColumns="False" DataKeyNames="member_id" DataSourceID="SqlDataSource1" OnRowDataBound="GridView1_RowDataBound">
                                    <Columns>
                                        <asp:BoundField DataField="member_id" HeaderText="Member ID" ReadOnly="True" SortExpression="member_id"></asp:BoundField>
                                        <asp:BoundField DataField="member_name" HeaderText="Member Name" SortExpression="member_name"></asp:BoundField>
                                        <asp:BoundField DataField="book_id" HeaderText="Book ID" SortExpression="book_id"></asp:BoundField>
                                        <asp:BoundField DataField="book_name" HeaderText="Book Name" SortExpression="book_name"></asp:BoundField>
                                        <asp:BoundField DataField="issue_date" HeaderText="Issue Date" SortExpression="issue_date"></asp:BoundField>
                                        <asp:BoundField DataField="due_date" HeaderText="Due Date" SortExpression="due_date"></asp:BoundField>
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
