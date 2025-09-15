<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%-- <%@ page import="java.util.List" %> --%>
<%-- <%@ page import="com.vo.Person" %> --%>
<%-- <%@ page import="com.dao.PersonDao" %> --%>
<%-- <%@ page import="com.mybatis.MyBatisConnectionFactory" %> --%>

<% request.setCharacterEncoding("utf-8");%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>list_jstl_paging.jsp</title>

<script type="text/javascript">

	// 검색기능
	function searchCheck(form) {
			
		if (form.keyword.value == "") {
			alert("검색할 단어를 입력하세요.");
			form.keyword.focus();
			
			return;
		}
		
		form.submit();
	}
	
	function initSelectOptionRadio() {
		
		// SelectOption : list count
		var select_list_count = "<%=request.getParameter("lines")%>";
		var length = document.getElementById("select_list_count").options.length;		
		
		for (var i=0; i<length; i++) {
			if (document.getElementById("select_list_count").options[i].value == select_list_count.toString()) {
				document.getElementById("select_list_count").options[i].selected = true;
			}
		}
		
		// SelectOption : sort item
		var sort_item = "<%=request.getParameter("sort_item")%>";
		var length = document.getElementById("select_sort_item").options.length;

		for (var i=0; i<length; i++) {
			if (document.getElementById("select_sort_item").options[i].value == sort_item.toString()) {
				document.getElementById("select_sort_item").options[i].selected = true;				
			}
		}
		
		// Radio : sort method
		// @ 틀린사용법
		// var sort_method = "<%=request.getParameter("sort_method")%>";
		var sort_method = getQueryParam("sort_method");
		
		if (sort_method != false)
			document.getElementById(sort_method).checked = true;
		else
			document.getElementById("ASC").checked = true;			
	}
	
	//@변경전
// 	function changeSelectOptionListCount(selectedIndex) {

// 		var length = document.getElementById("select_list_count").options.length;
// 		document.getElementById("select_list_count").options[selectedIndex].selected = true;
		
// 		var url = 'list_paging.jsp';
		
// 		url += '?lines=' + document.getElementById("select_list_count").options[selectedIndex].value;
		
// 		if (getQueryParam("sort_item") != false)
// 			url += "&sort_item=" + getQueryParam("sort_item");
			
// 		window.location.href = url;
// 	}
	//@변경후
	function changeSelectOptionListCount(selectedIndex) {

		//document.getElementById("select_list_count").options[selectedIndex].selected = true;
		
		var url = 'index.do';
		
		url = addUrlParam(url, "lines", document.getElementById("select_list_count").options[selectedIndex].value);
		
		if (getQueryParam("sort_item") != false)
			url = addUrlParam(url, "sort_item", getQueryParam("sort_item"));
		
		if (getQueryParam("sort_method") != false)
			url = addUrlParam(url, "sort_method", getQueryParam("sort_method"));
		
		window.location.href = url;
	}
	
	//@변경전
// 	function changeSelectOptionSortItem(selectedIndex) {
		
// 		var length = document.getElementById("select_sort_item").options.length;
// 		document.getElementById("select_sort_item").options[selectedIndex].selected = true;	
		
// 		var url = 'list_paging.jsp';
		
// 		if (getQueryParam("lines") != false) {
// 			url += '?lines=' + getQueryParam("lines");
// 			url += '&sort_item=' + document.getElementById("select_sort_item").options[selectedIndex].value;
// 		}
// 		else
// 			url += '?sort_item=' + document.getElementById("select_sort_item").options[selectedIndex].value;		

// 		window.location.href = url;
// 	}
	//@변경후
	function changeSelectOptionSortItem(selectedIndex) {
		
		//document.getElementById("select_sort_item").options[selectedIndex].selected = true;	
		
		var url = 'index.do';
		
		if (getQueryParam("lines") != false)
			url = addUrlParam(url, "lines", getQueryParam("lines"));
			
		url = addUrlParam(url, "sort_item", document.getElementById("select_sort_item").options[selectedIndex].value);
		
		if (getQueryParam("sort_method") != false)
			url = addUrlParam(url, "sort_method", getQueryParam("sort_method"));

		window.location.href = url;
	}	
	
	function changeRadioSortMethod(selectedRadio) {
		var url = 'index.do';
		
		if (getQueryParam("lines") != false)
			url = addUrlParam(url, "lines", getQueryParam("lines"));
	
		if (getQueryParam("sort_item") != false)
			url = addUrlParam(url, "sort_item", getQueryParam("sort_item"));
		
		url = addUrlParam(url, "sort_method", selectedRadio);
		window.location.href = url;
	}
	
	// 인터넷에서 구한 소스코드
	function getQueryParam(param) {
		
	    var result =  window.location.search.match(
	        new RegExp("(\\?|&)" + param + "(\\[\\])?=([^&]*)")
	    );

	    return result ? result[3] : false;
	}

	// 인터넷에서 구한 소스코드
	// URL Parameter를 만들어준다.
	function addUrlParam(url, key, value) {
	    var newParam = key+"="+value;
	    var result = url.replace(new RegExp("(&|\\?)"+key+"=[^\&|#]*"), '$1' + newParam);
	    
	    if (result === url) { 
	        result = (url.indexOf("?") != -1 ? url.split("?")[0]+"?"+newParam+"&"+url.split("?")[1] 
	           : (url.indexOf("#") != -1 ? url.split("#")[0]+"?"+newParam+"#"+ url.split("#")[1] 
	              : url+'?'+newParam));
	    }
	    
	    return result;
	}
	
</script>

</head>

<body onload="initSelectOptionRadio();">

	<a href=index.do>[list]</a> <a href=insert_form.html>[insert]</a><br>
	------------------------------------------------------------------<br>
	<b>@ List</b><br><br>

noOfRecords = ${noOfRecords}<br>
noOfPages = ${noOfPages}<br>
recordsPerPage = ${recordsPerPage}<br>
currentPage = ${currentPage}<br>
		
<br>
<br>

<!--  Total records -->
<table border=0 width=650>
	<tr>
		<!-- 갯수보기 -->
		<td align=left>
			<select onChange="changeSelectOptionListCount(this.options.selectedIndex);" id="select_list_count">
				<option value=3>3개 보기</option>
				<option value=5>5개 보기</option>
				<option value=10>10개 보기</option>
				<option value=20>20개 보기</option>
			</select>
		</td>
		
		<!-- 정렬컬럼 -->
		<td align=right>
			<select onChange="changeSelectOptionSortItem(this.options.selectedIndex);" id="select_sort_item">
				<option value='ID'>ID</option>
				<option value='NAME'>NAME</option>
				<option value='AGE'>AGE</option>
			</select>
<!-- 		</td> -->

		<!-- 정렬방식 (UP, DN) -->
<!-- 		<td align=right> -->
			<input type='radio' name='sort_method' id='DESC' value='DESC' onClick="changeRadioSortMethod(this.value)">DN
			<input type='radio' name='sort_method' id='ASC' value='ASC' onClick="changeRadioSortMethod(this.value)">UP
<!-- 		</td> -->
				
<!-- 		<td align=right> -->
			&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;총 ${noOfRecords} 개
		</td>
	</tr>
</table>

<table border=1 width=650 style="border-collapse:collapse;border:1px gray solid;">
	<tr>
		<th width='50'>Index</th>
		<th width='50'>Id</th>
		<th width='200'>Name</th>
		<th width='50'>Sex</th>
		<th width='50'>Age</th>
		<th width='50'>Count</th>
		<th width='100'>Date</th>
		<th width='100'>Birth</th>
	</tr>
		
	<c:forEach var="person" items="${personList}" varStatus="status">
	<tr>
		<td align=middle>${(currentPage-1)*recordsPerPage+status.count}</td>
		<td align=middle>${person.id}</td>
		<td align=middle><a href=content.jsp?id=${person.id}>${person.name}</a></td>
		<td align=middle>${person.sex}</td>
		<td align=middle>${person.age}</td>
		<td align=middle>${person.rcount}</td>
		<td align=middle>${person.date}</td>
		<td align=middle>${person.birth}</td>
	</tr>
	</c:forEach>	
</table>

<!-- Paging -->
<table border='0' width='650'>
	<tr>
		<td colspan=6 align=right>
			<c:if test="${currentPage != 1}">
				<a href='index.do?pages=${currentPage-1}&lines=${recordsPerPage}&sort_item=${sortItem}&sort_method=${sortMethod}'>[Prev]</a>
			</c:if>
			<c:if test="${currentPage < noOfPages}">
				<a href='index.do?pages=${currentPage+1}&lines=${recordsPerPage}&sort_item=${sortItem}&sort_method=${sortMethod}'>[Next]</a>
			</c:if>
		</td>
	</tr>
</table>

<!-- Search -->
<table border='0' width='650'>
	<tr>
		<td colspan=6 align=middle>
			<form name="search" method="post">
				<select name="keyfield">
					<option value="name"
						<c:out value="${cri.keyfield eq 'name' ? 'selected' : ''}" />>
					Name
					</option>
					<option value="sex"
						<c:out value="${cri.keyfield eq 'sex' ? 'selected' : ''}" />>
					Sex
					</option>
					<option value="age"
						<c:out value="${cri.keyfield eq 'age' ? 'selected' : ''}" />>
					Age
					</option>				
				</select>
				<input type="radio" name="compare" value="equals"
					<c:out value="${(cri.compare eq null) || (cri.compare eq 'equals') ? 'checked' : ''}" />>같음
				<input type="radio" name="compare" value="contains"
					<c:out value="${cri.compare eq 'contains' ? 'checked' : ''}" />>포함
				<input type="text" name="keyword" value="${cri.keyword}">
				<input type="button" value="검색" onclick="searchCheck(form)" />
			</form>
		</td>
	</tr>
</table>

</body>
</html>