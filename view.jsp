<%@ page import="java.sql.*" %>
<html>
	<head>
		<title> SMS Application </title>
		<link rel="stylesheet" href="mystyle.css" />
	</head>

	<body>
		<div class="nav">
			<a href="index.jsp"> Home </a>
			<a href="view.jsp"> View </a>
		</div>
		<br/>

		<%
			if (request.getParameter("r") != null)
			{
				int rno = Integer.parseInt(request.getParameter("r"));

				try
				{
					DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
					String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843217";
					Connection con = DriverManager.getConnection(url, "sql12843217", "m4QMUZBCtU");

					String sql = "delete from sms where rno=?";
					PreparedStatement pst = con.prepareStatement(sql);
					pst.setInt(1, rno);
					pst.executeUpdate();
					con.close();
				}
				catch(SQLException e)
				{
					out.println("sql issue " + e);
				}
				catch(Exception e)
				{
					out.println("issue " + e);
				}
			}
		%>

		<table border="3">
			<thead>
				<tr>
					<th> Rno </th>
					<th> Name </th>
					<th> Marks </th>
					<th> Delete </th>
					<th> Edit </th>
				</tr>
			</thead>
			<tbody>

		<%
				try
				{
					DriverManager.registerDriver(new com.mysql.cj.jdbc.Driver());
					String url = "jdbc:mysql://sql12.freesqldatabase.com:3306/sql12843217";
					Connection con = DriverManager.getConnection(url, "sql12843217", "m4QMUZBCtU");

					String sql = "select rno, name, marks from sms";
					PreparedStatement pst = con.prepareStatement(sql);
					ResultSet rs = pst.executeQuery();
					while(rs.next())
					{
						int rno = rs.getInt(1);
						String name = rs.getString(2);
						int marks = rs.getInt(3);
		%>
				<tr>
					<td><%=rno %></td>
					<td><%=name %></td>
					<td><%=marks %></td>
					<td> <a href="?r=<%=rno %>" onclick="return confirm('r u sure ???')"> Delete </a> </td>
					<td> <a href="./edit.jsp?r=<%=rno %>&n=<%=name %>&m=<%=marks %>"> Edit </a> </td>
				</tr>
		<%
					}
					rs.close();
					con.close();
				}
				catch(SQLException e)
				{
					out.println("sql issue " + e);
				}
				catch(Exception e)
				{
					out.println("issue " + e);
				}
		%>
			</tbody>
		</table>
	</body>
</html>
