<%@ include file="db.jsp" %>
<%
Statement st=conn.createStatement();
ResultSet rs=st.executeQuery("SELECT * FROM products");
%>
<style>
    /* Product Catalog Styling */

/* Reset and base styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    padding: 20px;
}

/* Container for the entire catalog */
.catalog-container {
    max-width: 1200px;
    margin: 0 auto;
    background: rgba(255, 255, 255, 0.95);
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
    backdrop-filter: blur(10px);
}

/* Header styling */
h2 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 30px;
    font-size: 2.5rem;
    font-weight: 700;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
    background: linear-gradient(45deg, #667eea, #764ba2);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

/* Table styling */
table {
    width: 100%;
    border-collapse: collapse;
    margin: 20px 0;
    background: white;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
}

/* Table header */
table th {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 15px 20px;
    text-align: left;
    font-weight: 600;
    font-size: 1.1rem;
    text-transform: uppercase;
    letter-spacing: 1px;
    border: none;
}

table th:first-child {
    border-top-left-radius: 10px;
}

table th:last-child {
    border-top-right-radius: 10px;
}

/* Table rows */
table tr {
    transition: all 0.3s ease;
    border-bottom: 1px solid #eee;
}

table tr:hover {
    background: linear-gradient(135deg, #f8f9ff 0%, #f0f2ff 100%);
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(102, 126, 234, 0.1);
}

table tr:last-child {
    border-bottom: none;
}

/* Table cells */
table td {
    padding: 15px 20px;
    border: none;
    color: #2c3e50;
    font-size: 1rem;
    vertical-align: middle;
}

/* Product name styling */
table td:first-child {
    font-weight: 600;
    color: #34495e;
    font-size: 1.1rem;
}

/* Price styling */
table td:nth-child(2) {
    font-weight: 700;
    color: #27ae60;
    font-size: 1.2rem;
}

/* Add to Cart button styling */
table td a {
    display: inline-block;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    text-decoration: none;
    padding: 10px 20px;
    border-radius: 25px;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    transition: all 0.3s ease;
    box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
}

table td a:hover {
    background: linear-gradient(135deg, #5a67d8 0%, #6b46c1 100%);
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
}

table td a:active {
    transform: translateY(0);
    box-shadow: 0 2px 10px rgba(102, 126, 234, 0.3);
}

/* View Cart link styling */
body > a {
    display: inline-block;
    margin-top: 30px;
    background: linear-gradient(135deg, #27ae60 0%, #2ecc71 100%);
    color: white;
    text-decoration: none;
    padding: 15px 30px;
    border-radius: 30px;
    font-weight: 700;
    font-size: 1.1rem;
    text-transform: uppercase;
    letter-spacing: 1px;
    transition: all 0.3s ease;
    box-shadow: 0 6px 20px rgba(39, 174, 96, 0.3);
    position: relative;
    overflow: hidden;
}

body > a:before {
    content: '? ';
    margin-right: 8px;
}

body > a:hover {
    background: linear-gradient(135deg, #219a52 0%, #27ae60 100%);
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(39, 174, 96, 0.4);
}

body > a:active {
    transform: translateY(-1px);
}

/* Responsive design */
@media (max-width: 768px) {
    .catalog-container {
        padding: 20px;
        margin: 10px;
    }
    
    h2 {
        font-size: 2rem;
        margin-bottom: 20px;
    }
    
    table {
        font-size: 0.9rem;
    }
    
    table th,
    table td {
        padding: 10px 12px;
    }
    
    table td a {
        padding: 8px 16px;
        font-size: 0.9rem;
    }
    
    body > a {
        padding: 12px 24px;
        font-size: 1rem;
        width: 100%;
        text-align: center;
        margin-top: 20px;
    }
}

@media (max-width: 480px) {
    table {
        display: block;
        overflow-x: auto;
        white-space: nowrap;
    }
    
    table th,
    table td {
        padding: 8px 10px;
        font-size: 0.8rem;
    }
    
    h2 {
        font-size: 1.8rem;
    }
}

/* Loading animation for dynamic content */
@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

table tr {
    animation: fadeIn 0.5s ease-in-out;
}

table tr:nth-child(1) { animation-delay: 0.1s; }
table tr:nth-child(2) { animation-delay: 0.2s; }
table tr:nth-child(3) { animation-delay: 0.3s; }
table tr:nth-child(4) { animation-delay: 0.4s; }
table tr:nth-child(5) { animation-delay: 0.5s; }
</style>
<h2>Product Catalog</h2>
<table border="1">
<tr><th>Name</th><th>Price</th><th>Action</th></tr>
<% while(rs.next()){ %>
<tr>
  <td><%=rs.getString("name")%></td>
  <td>?<%=rs.getDouble("price")%></td>
  <td><a href="cart.jsp add=<%=rs.getInt("id")%>">Add to Cart</a></td>
</tr>
<% } %>
</table>
<a href="cart.jsp">View Cart</a>
