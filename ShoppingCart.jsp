<%@ page import="java.io.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart Simulator</title>
</head>
<body>

<h2>Simple Shopping Cart</h2>

<form method="post">

Select Product:
<select name="product">
    <option value="500">Shoes - 500</option>
    <option value="300">Shirt - 300</option>
    <option value="200">T-Shirt - 200</option>
    <option value="100">Cap - 100</option>
</select>

<br><br>

Enter Quantity:
<input type="number" name="qty" required>

<br><br>

<input type="submit" value="Add to Cart">

</form>

<br>

<%

if(request.getParameter("product") != null && request.getParameter("qty") != null)
{
    int price = Integer.parseInt(request.getParameter("product"));
    int qty = Integer.parseInt(request.getParameter("qty"));

    int total = price * qty;

    out.println("<h3>Total Price = " + total + "</h3>");
}

%>

</body>
</html>git