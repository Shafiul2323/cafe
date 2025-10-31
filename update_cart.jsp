<%@ page import="java.util.*" %>
<%
    String itemId = request.getParameter("item_id");
    String action = request.getParameter("action");
    
    // Get the cart from session or create a new one
    Map<String, Integer> cart = (Map<String, Integer>) session.getAttribute("cart");
    if (cart == null) {
        cart = new HashMap<>();
    }
    
    if (action != null && itemId != null) {
        int currentQuantity = cart.getOrDefault(itemId, 0);
        
        switch (action) {
            case "increase":
                // Only increase by 1
                cart.put(itemId, currentQuantity + 1);
                break;
            case "decrease":
                // Only decrease if quantity > 0
                if (currentQuantity > 1) {
                    cart.put(itemId, currentQuantity - 1);
                } else {
                    // Remove if quantity would go to 0
                    cart.remove(itemId);
                }
                break;
            case "remove":
                cart.remove(itemId);
                break;
        }
        
        // Update the session
        session.setAttribute("cart", cart);
    }
    
    // Redirect back to the cart page
    response.sendRedirect("add_to_cart.jsp");
%>