<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<!-- add favicon -->
	<title>ROYAL OAK</title>
	<link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Handjet:wght@200;300;700&family=Inconsolata:wght@300;400;600;700;800&family=
    Poppins:wght@100;200;300;400;600;700&family=Titillium+Web:ital,wght@0,300;0,400;0,600;0,700;1,200&display=swap" rel="stylesheet">
    <script src="https://kit.fontawesome.com/471c4e19ff.js" crossorigin="anonymous"></script>

	<style>
		<!-----Footer CSS------->

.footer{
    padding: 0;
    margin: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}
.fcontainer{
    background-color: black;
}
.row{
    display: flex;
    justify-content: space-between;
    padding: 40px 100px;
}
.footer-col ul{
    list-style: none;
}
.footer-col h4{
    color: white;
    margin-top: 25px;
    font-size: 22px;
    position: relative;
    font-family: 'Ubuntu', sans-serif;
}
.footer-col h3::before{
    content: '';
    width: 70px;
    height: 2px;
    position: absolute;
    background-color: #b61ee9;
    bottom: -10px;
}
.footer-col ul li{
    padding: 10px 0;
}
.footer-col ul li a{
    color: white;
    text-decoration: none;
    font-size: 16px;
    opacity: 0.7;
    transition: 0.5s;
}
.footer-col ul li a:hover{
    opacity: 1;
}
.footer-col form input{
    border: none;
    width: 250px;
    height: 45px;
    display: block;
    padding-left: 20px;
    margin: 14px 0;
}
.footer-col .inputSubmit{
    padding: 0px 20px;
    background-color: #b61ee9;
    border: none;
    color: white;
}
.col p{
    color: white;
}
.row hr{
    opacity: 0.7;
}
.row .socialIcons i{
    display: inline-block;
    color: white;
    font-size: 20px;
    margin: 0 15px;
    transition: 0.5s;
}
.row .socialIcons i:hover{
    color: #b61ee9; 
}
@media (max-width: 600px){
    footer .row{
        flex-direction: column;
        padding: 20px 30px;
    }

    footer .footer-col ul{
        margin-left: 20px;
        margin-bottom: 20px;
    }
    .footer-col input{
        width: 100%;
    }
}
	</style>
	

</head>
<body>
<!---Footer-->
    <section>
        <footer class="footer">
            <div class="fcontainer">
                <div class="row">
                    <!--1st column-->
                    <div class="footer-col">
                        <h4>Pages</h4>
                        <ul>
                            <li><a href="#">Contact Us</a></li>
                            <li><a href="#">About Us</a></li>
                            <li><a href="#">Privacy Policy</a></li>
                            <li><a href="#">Terms & Conditions</a></li>
                        </ul>
                    </div>
                    <!--2nd column-->
                    <div class="footer-col">
                        <ul>
                            <br>
                            <br>
                            <li><a href="#">Promotions</a></li>
                            <li><a href="#">Careers</a></li>
                            <li><a href="#">News</a></li>
                            <li><a href="#">FAQs</a></li>
                        </ul>
                    </div>
                    <!--3rd column-->
                    <div class="footer-col">
                        <h4>Office</h4>
                        <ul>
                            <li><a href="">312, Galle Rd</a></li>
                            <li><a href="">Kollupitiya</a></li>
                            <li><a href="">+97 123134235</a></li>
                            <li><a href="">support@eventplanning.com</a></li>
                        </ul>
                    </div>
                    <!--4th column-->
                    <div class="footer-col">
                        <h4>Newsletter</h4>
                        <form action="">
                            <input type="text" placeholder="Your Name" class="inputName">
                            <input type="email" placeholder="Your Email" class="inputEmail">
                            <input type="submit" value="submit" class="inputSubmit">
                        </form>   
                    </div>
                </div>
                <hr>
                <div class="row">
                    <div class="col">
                        <p>&#169; 2024 Event Planning. All Rights Reserved.</p>
                    </div>
                    <div class="socialIcons">
                        <a href=""><i class="fa-brands fa-facebook"></i></a>
                        <a href=""><i class="fa-brands fa-instagram"></i></a>
                        <a href=""><i class="fa-brands fa-twitter"></i></a>
                        <a href=""><i class="fa-brands fa-youtube"></i></a>
                    </div>
                </div>
            </div>
        </footer>
    </section>
    <!---Footer End-->
	
</body>
</html>
