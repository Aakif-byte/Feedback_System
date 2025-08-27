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
		*{
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Titillium Web', sans-serif;
}
header{
    position: fixed;
    top: 0;
    width: 100%;
    z-index: 9999;
}
.logo{
    padding-left: 8px;
    color: white;
}
.topnav li a{
    color: white;
}

img.logoimg{
    margin-left: 10px;
    width: 70px;
    height:70px;
    margin-top: 3px;
    align-items: left;
    position: absolute;
    cursor: pointer;
    z-index: 99;
}

div.header{
    background-color: #dedede;  
    width: 100%;    
}

div.image{
    width: 100%;
    height: 25%;
    padding: 0 90px;
    padding-right: 5px;
}

.nav{
    position: relative;
    padding: 10px 40px 10px 70px;
    border:1px solid #000;
    border-left: none;
    border-right: none;
}

.nav ul{
    display: flex;
    list-style: none;
    align-items: center;
    justify-content: center;
}

.nav ul div.topnav{
    padding-right: 35px;
    padding-top: 15px;
    display: inline-flex;
}

.nav ul div.topnav a {
    display: block;
    text-decoration: none;
    font-size: 18px;
    padding: 0 12px;
}

.nav ul div.topnav a:hover {
    color: #f44336;
}


.nav ul{
    display: flex;
    list-style: none;
    align-items: center;
    justify-content: center;
}

.nav ul li{
    float :left
}

#log_sign {
    position: absolute;
    top: 10px;
    right: 20px;
}

.nav ul li button.login-button{
    background-color: #e4b344;
    border: none;
    color: white;
    padding: 11px 32px;
    text-align: center;
    text-decoration: none;
    display: inline-block;
    font-size: 16px;
    margin: 4px 20px;
    cursor: pointer;
    border-radius: 5px;
    margin-right: 0;
}

.nav ul li button.login-button:hover{
    background-color: silver;

}


.nav ul li button.signup {
    background-color: #e4b344;
    border: none;
    color: white;
    padding: 11px 32px;
    text-align: center;
    text-decoration: none;
    display: inline-block;
    font-size: 16px;
    margin: 4px 20px;
    cursor: pointer;
    border-radius: 5px;
    margin-right: 0;
}

.nav ul li button.signup a{
    text-decoration: none;
    color: white;
}


.nav ul li button.signup:hover{
    background-color: silver;

}


/*Header End*/
	</style>

</head>
<body>


	
	<!------------------- header section begin --------------------------->
    <header>
		
        <div class="nav-position" style="position: sticky; top: 0;">
	        <div>
	           
	        </div>

	        <div class="nav" style="background: linear-gradient(to right, #00093c, #2d0b00) ; height: 76.5px;">
		        <ul>
		            <div class="topnav">
		            	<li><h1> Event Planner</h1></li>
		                <li><a class="active" href="../Register/Home.html"> HOME </a></li>
		                <li><a href="../booking/about.html"> ABOUT </a></li>
		                <li><a href="../dining/dining.html"> SERVICES </a></li>
		                <li><a href="../events/events.html"> EVENTS </a></li>
		                <li><a href="../booking/booking.php"> BOOK NOW </a></li>
		                <li><a href="../booking/booking.php"> OUR TEAM </a></li>
						<li><a href="contact.html"> CONTACT </a></li>
						<li><a href="customer-form.jsp"> FEEDBACK </a></li>
		            </div>
		            
		            <div id="log_sign"> 
			            <li class="log">
			                <button class="login-button">
			                	<a href="../Register/login.html" style="text-decoration: none;">Login
			                	</a>
			                </button>
			            </li>
						<li class="sign">
			                <button class="signup">
			                  	<a href="../Register/Register.html">
			                  		Sign Up
			                  	</a>
			                </button>
			            </li>
			        </div> 
		        </ul>
	        </div>
    	</div>
	</header>

    <!-----------------------------Header End----------------------->
</body>
</html>