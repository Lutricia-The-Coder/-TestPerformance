<%-- 
    Document   : get_test_statistics
    Created on : Apr 18, 2026, 11:57:37 PM
    Author     : lucas
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Get Test Statistics Page</title>
    </head>
    <body>
        <h1>Get Test Statistics</h1>
        
        
        <p>
            Please click on the button below to get test statistics
        </p>
        
        
        <form action="GetTestStatisticsServlet.do" method="GET">
            <table>
                <tr>
                    <td></td>
                    <td><input type="submit" value="GET TEST STATISTICS" /></td>
                </tr>
            </table>
            
        </form>
    </body>
</html>
