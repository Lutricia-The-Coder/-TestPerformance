<%-- 
    Document   : get_student_using_age
    Created on : Apr 19, 2026, 12:12:18 AM
    Author     : lucas
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Student Using Age Page</title>
    </head>
    <body>
        <h1>Get Student Using Age</h1>
        
        <p>
            Please enter the age values of the student below.
        </p>
        
        
        <form action="GetStudentUsingAgeServlet.do" method="POST">
            <table>
                <tr>
                    <td>Minimum age:</td>
                    <td><input type="text" name="minAge"/></td>
                </tr>
                
                <tr>
                    <td>Maximum age: </td>
                    <td><input type="text" name="maxAge"/></td>
                </tr>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET" /></td>
                </tr>
                
            </table>    
        </form>
    </body>
</html>
