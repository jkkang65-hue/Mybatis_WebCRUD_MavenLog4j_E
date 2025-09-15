package com.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;
import com.vo.Person;
import com.vo.SearchCriteria;

/**
 * Servlet implementation class PersonServlet
 */
@WebServlet("/index.do")
//@WebServlet("/personServlet.do")
public class PersonServlet extends HttpServlet {

	/**
	 * @see Servlet#init(ServletConfig)
	 */
	public void init(ServletConfig config) throws ServletException {
		
		System.out.println("####### ^^^^^^ ######");
	}
	
	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
							throws ServletException, IOException
	{
		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
		
		// Paging calculation
		int pages = 1;
		int recordsPerPage = 5;
		String sortItem = "ID";
		String sortMethod = "ASC";
		
		if (request.getParameter("lines") != null) {
			recordsPerPage = Integer.parseInt(request.getParameter("lines"));
			//System.out.println("debug> PersonServlet.java - recordsPerPage = " + recordsPerPage);
		}
//		else
//			System.out.println("debug> recordsPerPage = " + recordsPerPage);
		
		
		if (request.getParameter("pages") != null)
			pages = Integer.parseInt(request.getParameter("pages"));

		if (request.getParameter("sort_item") != null)
			sortItem = request.getParameter("sort_item");
		
		if (request.getParameter("sort_method") != null)
			sortMethod = request.getParameter("sort_method");
		
		//System.out.printf("debug> pages = %d, recordsPerPage = %d\n", pages, recordsPerPage); 
		
		int offset = (pages-1) * recordsPerPage;
		
		List<Person> persons = personDao.selectAllLimit(offset, recordsPerPage, sortItem, sortMethod);
		
		//int noOfRecords = personDao.getNoOfRecords();
		int noOfRecords = personDao.selectCount();
		int noOfPages = (int) Math.ceil(noOfRecords * 1.0 / recordsPerPage);
		
		request.setAttribute("personList", persons);		
		request.setAttribute("noOfRecords", noOfRecords);
		request.setAttribute("noOfPages", noOfPages);
		request.setAttribute("recordsPerPage", recordsPerPage);
		request.setAttribute("currentPage", pages);
		request.setAttribute("sortItem", sortItem);
		request.setAttribute("sortMethod", sortMethod);
		
		RequestDispatcher rd = request.getRequestDispatcher("list_jstl_paging.jsp");
		//RequestDispatcher rd = request.getRequestDispatcher("list_jstl_no_paging.jsp");
		
		rd.forward(request, response);		
	}
	
	/**
	 * @throws IOException 
	 * @throws ServletException 
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
							throws ServletException, IOException
	{
		request.setCharacterEncoding("utf8");
		
		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
		
		// Paging calculation
		int pages = 1;
		int recordsPerPage = 3;
		String sortItem = "ID";
		String sortMethod = "ASC";
		
		if (request.getParameter("lines") != null) {
			recordsPerPage = Integer.parseInt(request.getParameter("lines"));
			System.out.println("debug> PersonServlet.java - recordsPerPage = " + recordsPerPage);
		}
		
		if (request.getParameter("pages") != null)
			pages = Integer.parseInt(request.getParameter("pages"));

		if (request.getParameter("sort_item") != null)
			sortItem = request.getParameter("sort_item");
		
		if (request.getParameter("sort_method") != null)
			sortMethod = request.getParameter("sort_method");
		
		//System.out.printf("debug> pages = %d, recordsPerPage = %d\n", pages, recordsPerPage); 
		
		int offset = (pages-1) * recordsPerPage;
		
		SearchCriteria cri = new SearchCriteria(request.getParameter("keyfield"),
										request.getParameter("keyword"),
										request.getParameter("compare"));
	
		System.out.println("Debug> cri = " + cri);
		
		//List<Person> persons = personDao.selectAllLimit(offset, recordsPerPage, sortItem, sortMethod);
		List<Person> persons = personDao.selectSearchAllLimit(offset, recordsPerPage, sortItem, sortMethod, cri);
		
		//int noOfRecords = personDao.getNoOfRecords();
		int noOfRecords = personDao.selectSearchCount(cri);
		int noOfPages = (int) Math.ceil(noOfRecords * 1.0 / recordsPerPage);

		request.setAttribute("personList", persons);		
		request.setAttribute("noOfRecords", noOfRecords);
		request.setAttribute("noOfPages", noOfPages);
		request.setAttribute("recordsPerPage", recordsPerPage);
		request.setAttribute("currentPage", pages);
		request.setAttribute("sortItem", sortItem);
		request.setAttribute("sortMethod", sortMethod);
		request.setAttribute("cri", cri);
		
		RequestDispatcher rd = request.getRequestDispatcher("list_jstl_paging.jsp");		
		rd.forward(request, response);		
	}
}