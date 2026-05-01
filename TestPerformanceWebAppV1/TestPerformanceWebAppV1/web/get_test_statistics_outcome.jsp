<%-- 
    Document   : get_test_statistics_outcome
    Created on : Apr 19, 2026, 1:16:53 AM
    Author     : lucas
--%>

<%@page import="za.ac.tut.entities.Student"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get List Outcome Page</title>
    </head>
    <body>
        <hl>Get list outcome</hl>
        
        <%

        List<Student> list = (List<Student>) request.getAttribute ("list");
        Integer cnt = (Integer) request.getAttribute ("cnt");
        Integer cntPassed = (Integer) request.getAttribute ("cntPassed");
        Integer cntFailed = (Integer) request.getAttribute ("cntFailed");
        Integer numMales = (Integer) request.getAttribute ("numMales");
        Integer numFemales = (Integer) request.getAttribute ("numFemales");
        Integer numMalesPassed = (Integer) request.getAttribute ("numMalesPassed") ;
        Integer numFemalesPassed = (Integer) request.getAttribute ("numFemalesPassed");
        Integer numMalesFailed = (Integer) request.getAttribute ("numMalesFailed");
        Integer numFemalesFailed = (Integer) request.getAttribute ("numFemalesFailed");
        Double highestMark = (Double) request.getAttribute ("highestMark");
        Double lowestMark = (Double) request.getAttribute ("lowestMark");
        Double avgMark = (Double) request.getAttribute ("avgMark") ;
        
        %>
        
        <table>
        <tr>
            <td>Number of students that wrote the test :</td>
            <td><%=cnt%></td>
        </tr> 
        <tr>
        <td>Number of students that passed: </td>
         <td><%=cntPassed%></td>
        </tr>
        <tr>
            <td>Number of students that failed: </td>
            <td><%=cntFailed%></td>
        </tr>
        <tr>
            <td>Number of male students :</td>
            <td><%=numMales%></td>
        </tr>
        <tr>
            <td>Number of female students :</td>
            <td><%=numFemales%></td>
        </tr>
        <tr>
            <td>Number of male students that passed: </td>
            <td><%=numMalesPassed%></td>
        </tr>
        <tr>

            <td>Number of female students that passed: </td>
            <td><%=numFemalesPassed%></td>
        </tr>
        <tr>
            <td>Number of male students that failed :</td>
            <td><%=numMalesFailed%></td>
        </tr>
        <tr>
            <td>Number of female students that failed :</td>
            <td><%=numFemalesFailed%></td>
        </tr>
        
        <tr>
            <td>Highest mark :</td>
            <td> <%= highestMark%>%</td>
        </tr>
        <tr>
            <td>Lowest mark :</td>
            <td><%=lowestMark%>%</td>
        </tr>
        <tr>
            <td>Average mark :</td>
            <td> <%= avgMark%>%</td>
        </tr>
        
        
        </table>
    <p>
        Below is the class list:
    </p>


        <table>
            <%
        for(int i = 0; i < list.size (); i++) {
            Student p = list.get(i);
            Long id = p.getId();
            String name = p.getFirstName ();
            String surname = p.getLastName();
            String gender = p.getGender();
            Integer age = p.getAge();
            Double percMarkObtained = p.getPercMarkObtained();

    %>
    <tr>
    <td>ID :</td>
        <td><%=name%></td>
        
  
        
     </tr>
     <tr>

        <td>Name :</td>
        <td><%=name%></td>
    </tr>
    <tr>
        <td>Surname: </td>
        <td><%=surname%></td>
    </tr>
    <tr>
        <td>Age :</td>
        <td><%=age%></td>
    </tr>
    <tr>

        <td>Gender :</td>
        <td><%=gender%></td>
    </tr>
    <tr>
        <td>Mark obtained: </td>
        <td> <%= percMarkObtained%>%</td>
</tr>
    
    <%
        
        }
        %>

        </table>
        
        <p> Please click <a href="menu.jsp"> here </a>to get back to the menu page or <a href="index.html"> here </a> to the main page
        </p>
    </body>
</html>
