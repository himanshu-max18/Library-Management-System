<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="homepage.aspx.cs" Inherits="Library_Management_System.homepage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section>
        <img src="Images/home-bg.jpg" class="img-fluid"/>
    </section>

    <section>
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <center>
                    <h2>Our Features</h2>
                    <p><b>Our 3 Primary Features-</b></p>
                    </center>
                </div>
            </div>
            <div class="row">
                <div class="col-md-4">
                    <center>
                    <img src="Images/digital-inventory.png" width="150px"/>
                    <h4>Digital Book Inventory</h4>
                    <p>
                        Revolutionize your book collection with Our digital inventory.
                    </p>
                    </center>
                </div>

                <div class="col-md-4">
                    <center>
                        <img src="Images/search-online.png" width="150px" />
                        <h4>Search Books</h4>
                        <p>
                            "Find your next great read with our efficient book search." Let's keep the literary magic alive! 📚
                        </p>
                    </center>
                </div>

                <div class="col-md-4">
                    <center>
                        <img src="Images/defaulters-list.png" width="150px" />
                        <h4>Defaulters List</h4>
                        <p>
                             "Track library defaulters seamlessly with our efficient system." Let’s keep things running smoothly. 📖                       
                        </p>
                    </center>
                </div>
            </div>
        </div>
    </section>

    <section>
        <img src="Images/in-homepage-banner.jpg" class="img-fluid"/>
    </section>

    <section>
    <div class="container">
        <div class="row">
            <div class="col-12">
                <center>
                <h2>Our Processes</h2>
                <p><b>We Have a simple 3 Step Process-</b></p>
                </center>
            </div>
        </div>
        <div class="row">
            <div class="col-md-4">
                <center>
                <img src="Images/sign-up.png" width="150px"/>
                <h4>Sign Up</h4>
                <p>
                    "Join our library community by signing up today!" Ready to explore the endless shelves? 📚
                </p>
                </center>
            </div>

            <div class="col-md-4">
                <center>
                    <img src="Images/search-online.png" width="150px" />
                    <h4>Search Books</h4>
                    <p>
                        "Find your next great read with our efficient book search." Let's keep the literary magic alive! 📚
                    </p>
                </center>
            </div>

            <div class="col-md-4">
                <center>
                    <img src="Images/library.png" width="150px" />
                    <h4>Visit Us</h4>
                    <p>
                         "Experience our library's treasures firsthand—come visit us today!" Let the book adventure begin. 📚🚶‍♂️                       
                    </p>
                </center>
            </div>
        </div>
    </div>
</section>
</asp:Content>
