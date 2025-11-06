<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About Us</title>
<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background-image: linear-gradient(to right ,#D7E7FF,#80B3FF);

}
.navbar {
    background-color:#335C81;
    display: flex;
    justify-content: space-between;
    padding: 0.1rem 2rem;
    box-shadow: 0 4px 6px rgba(235, 225, 225, 0.1);
    /* border-bottom: 5px solid chocolate; */
    border-bottom: 5px solid #2F4858;
    
    
}
.navbar h1 {
    /* margin: 0; */
    color: #fffefe;
    font-size: 1.5rem;
}
.nav-links {
    display: flex;
    list-style: none;
}
.nav-links li {
    margin: 0 1rem;
}
.nav-links a {
    text-decoration: none;
    color: #fdf6f6;
    font-size: 1.25rem;
    padding: 0.5rem 1rem;
    border-radius: 4px;
    transition: background-color 0.3s ease;
}
.nav-links a:hover {
    background-color: #d6c3b1;
    color: #000;
}
.p-about{
    /* display: block; */
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    background-color:  #f5f5f5;
    border: 4px solid #335C81;
    border-top: 10px solid #335C81;
    border-radius: 12px;
    width: 1000px;
    max-height: 800px;
    font-size: 23px;
    margin-top: 6%;
    margin-left: 13%;
    padding: 3%;
    line-height: 1.5em;
    text-align: justify;
    letter-spacing: 0.05em;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 

}
.btn{
    display: inline-block;
    text-decoration: none;
    background-color: #335C81;
    color: #fff; 
    padding: 10px 20px; 
    border-radius: 5px; 
    font-weight: bold; 
    /* transition: background-color 0.3s; */
}
.btn:hover {
    background-color: #e6c96c; 
  }
span{
    font-weight: bold;
    /* border: 3px dashed chocolate; */
}
  
</style>
</head>
<body>
<%@include file="mainnavbar.jsp" %>
 <p class="p-about"><span>ABOUT</span><br>Improving interaction between politicians and citizens means making it easier for people to communicate with their 
            elected leaders. This can help citizens share their concerns, give feedback and stay updated on what the politicians
             are doing. By strengthening this connection, politicians can better understand what their community needs and citizens
              can feel more heard and involved in the decision-making process. This leads to a more transparent and responsive 
              government.</p>

</body>
</html>