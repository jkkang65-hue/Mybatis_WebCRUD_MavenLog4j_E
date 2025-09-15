<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.vo.Person" %>
<%@ page import="com.dao.PersonDao" %>
<%@ page import="com.mybatis.MyBatisConnectionFactory" %>
<%@ page import="com.vo.Person" %>

<%
	int id = Integer.parseInt(request.getParameter("id"));

	//out.println("debug> id : " + id + "<br>");
	
	PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
	Person person = new Person();
	
	int n = personDao.updateRcount(id);
	person = personDao.selectById(id);
	
	//out.println("debug> name : " + person.getName() + "<br>");
%>

<a href=index.do>[list]</a> <a href=insert_form.html>[insert]</a><br>
---------------------------------<br>

<table>
	<tr>
		<td colspan=2><b>@ Content</b></td>
	</tr>

	<tr>
		<td align="right">Id : </td>
		<td><%=person.getId()%></td>
	</tr>
	
	<tr>
		<td align="right">Name : </td>
		<td><%=person.getName()%></td>
	</tr>
	<tr>
		<td align="right">Sex : </td>
		<td><%=person.getSex()%></td>
	</tr>
	<tr>
		<td align="right">Age : </td>
		<td><%=person.getAge()%></td>
	</tr>
	<tr>
		<td align="right">Count : </td>
		<td><%=person.getRcount()%></td>
	</tr>	
	<tr>
		<td align="right">Date : </td>
		<td><%=person.getDate()%></td>
	</tr>
	<tr>
		<td align="right">Birth : </td>
		<td><%=person.getBirth()%></td>
	</tr>
	
	<tr>
		<td>&nbsp;</td>
		<td>&nbsp;</td>
	</tr>			
	<tr>
		<td align="center"><input type="button" value="수정"
			onclick="document.location.href='update_form.jsp?id=<%=person.getId()%>'">
			<input type="button" value="삭제"
			onclick="document.location.href='delete.jsp?id=<%=person.getId()%>'">
		</td>
	</tr>
</table>
