<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"  %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Employee Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
            padding-top: 150px;
            transition: background-image 0.5s ease;
        }

        .welcome-bar {
            position: fixed;
            top: 0;
            width: 100%;
            text-align: center;
            padding: 15px 0;
            font-size: 24px;
            font-weight: bold;
            color: whitesmoke;
            z-index: 1000;
        }
        .welcome-bar:hover{
            text-decoration: none;
            color: beige;
        }

        nav {
            position: fixed;
            top: 55px;
            width: 100%;
            display: flex;
            justify-content: center;
            gap: 30px;
            padding: 15px 0;
            z-index: 999;
            background-color: transparent;
        }

        nav a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            font-size: 18px;
            cursor: pointer;
        }

        nav a:hover {
            text-decoration: underline;
            color: bisque;
        }

        .container,
.section-content,
.home-content {
    max-width: 95%;
    margin: 30px auto;
    background: rgba(255, 255, 255, 0.85);
    padding: 30px;
    border-radius: 25px;
    border: 2px solid #444;
    display: none;

    /* IMPORTANT FIX */
    height: auto;
    min-height: fit-content;
    overflow-x: auto;

    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
}
        
        .home-content:hover{
            text-decoration: none;
            color: black;
        }


        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-top: 12px;
            font-weight: bold;
        }

        input,
        select,
        textarea {
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #aaa;
            border-radius: 5px;
            
        }

        .gender {
            display: flex;
            justify-content: space-around;
            margin-top: 5px;
        }

        .gender label {
            font-weight: normal;
        }

        button {
            margin-top: 20px;
            padding: 12px;
            background-color: lightblue;
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #005f9e;
        }

        .home-content {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: darkslategray;
            
           
        }
        table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
    background-color: rgba(255, 255, 255, 0.95);
}

th, td {
    border: 1px solid #333;
    padding: 10px;
    text-align: center;
    font-size: 14px;
    color: #000;
}

th {
    background-color: #2c3e50;
    color: #fff;
    font-weight: bold;
}

tr:nth-child(even) {
    background-color: #f2f2f2;
}

tr:hover {
    background-color: #dbeafe;
}

td a {
    text-decoration: none;
    color: #005f9e;
    font-weight: bold;
}

td a:hover {
    text-decoration: underline;
    color: red;
}
        
        #home {
    display: block;
}
        
        
    </style>
</head>

<body>
    <div class="welcome-bar" >
        <h3>WELCOME TO EMPLOYEE MANAGEMENT SYSTEM</h3>
    </div>

    <nav>
        <a href="admin.jsp">Admin</a>
        <a href="findAll">ViewAllEmployees</a>
        <a href="viewbyid.jsp">ViewById</a>
        
        <a href="logout">Logout</a>
        <a href="aboutus.jsp">About Us</a>
        <a href="contactus.jsp">Contact Us</a>
    </nav>

    <div id="home" class="container">
        <center> <h2>Welcome to Admin DashBoard!</h2></center>
        
        <table>
        <tr>
        <th>Id</th>
        <th>Name</th>
        <th>Age</th>
        <th>Email</th>
        <th>Password</th>
        <th>Gender</th>
        <th>Mobile</th>
        <th>Department</th>
        <th>Address</th>
        <th>Update</th>
        <th>Delete</th>
        </tr>
        
        <c:forEach var="employee" items="${employee}">
        <tr>
        <td>${employee.id}</td>
        <td>${employee.name}</td>
        <td>${employee.age}</td>
        <td>${employee.email}</td>
        <td>${employee.password}</td>
        <td>${employee.gender}</td>
        <td>${employee.mobile}</td>
        <td>${employee.department}</td>
        <td>${employee.address}</td>
        <td><a href="update.jsp?id=${employee.id}&name=${employee.name}&age=${employee.age}&email=${employee.email}&password=${employee.password}&gender=${employee.gender}&mobile=${employee.mobile}&department=${employee.department}&address=${employee.address}">update</a></td>
        <td><a href="delete?id=${employee.id}">delete</a></td>
        </tr>
        </c:forEach>
        
        </table>
    </div>
    <div id="registration" class="container">
        
    </div>
    <div id="login" class="container">
        
    </div>

    <div id="admin" class="section-content">
        
    </div>

    <div id="about" class="section-content">
        
    </div>

    <div id="contact" class="section-content">
        
    </div>

    <script>
        function showSection(sectionId) {
            const sections = ['home', 'registration', 'login', 'admin', 'about', 'contact'];
            const backgrounds = {
            		home: 'url(https://iris.b-cdn.net/wp-content/uploads/2025/04/futuristic-digital-background-abstract-connections-technology-and-digital-network-3d.jpg_s1024x1024wisk20cY-KJ0_6V4JB1BXphaMt1imebaEDc6_WDMJ71Bd_h5Mk.jpg)',
                registration: 'url(https://t4.ftcdn.net/jpg/09/02/53/81/240_F_902538150_JCEcejSQkRHHR7d5jE1nbmfhXHdcd9E3.jpg)',
                login: 'url(https://t4.ftcdn.net/jpg/09/02/53/81/240_F_902538150_JCEcejSQkRHHR7d5jE1nbmfhXHdcd9E3.jpg)',
                admin: 'url(https://t4.ftcdn.net/jpg/09/02/53/81/240_F_902538150_JCEcejSQkRHHR7d5jE1nbmfhXHdcd9E3.jpg)',
                about: 'url(https://t4.ftcdn.net/jpg/09/02/53/81/240_F_902538150_JCEcejSQkRHHR7d5jE1nbmfhXHdcd9E3.jpg)',
                contact: 'url(https://t4.ftcdn.net/jpg/09/02/53/81/240_F_902538150_JCEcejSQkRHHR7d5jE1nbmfhXHdcd9E3.jpg)',
            };

            sections.forEach(id => {
                document.getElementById(id).style.display = (id === sectionId) ? 'block' : 'none';
            });

            document.body.style.backgroundImage = backgrounds[sectionId] || '';
        }

        showSection('home');
    </script>

</body>

</html>