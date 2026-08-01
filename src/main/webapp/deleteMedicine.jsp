<%@ page import="com.dao.MedicineDao" %>
<%@ page import="com.db.DBConnect" %>
<%
int id = Integer.parseInt(request.getParameter("id"));
MedicineDao dao = new MedicineDao(DBConnect.getConn());
boolean success = dao.deleteMedicine(id);
if (success) {
    response.sendRedirect("view_medicines.jsp?msg=deleted");
} else {
    response.sendRedirect("view_medicines.jsp?msg=error");
}
%>
