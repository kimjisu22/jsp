package test.com.filter;

import java.awt.image.ImagingOpException;
import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;

public class LoginKimjisu implements Filter{
	private FilterConfig filterConfig=null;
	
	@Override
	public void init(FilterConfig filterConfig) throws SecurityException {
		System.out.println("Filter01 초기화...");
		this.filterConfig=filterConfig;
	}
	
	@Override
	public void doFilter(ServletRequest request, ServletResponse response,
	FilterChain filterChain) throws ImagingOpException, ServletException, IOException {
		System.out.println("Filter01.jsp 수행...");
		String name=request.getParameter("name");
		
		if (name==null || name.equals("")) {
			response.setCharacterEncoding("UTF-8");
			response.setContentType("text/html; charset=UTF-8");
			PrintWriter writer = response.getWriter();
			String message="입력된 name 값은 null입니다.";
			writer.println(message);
			return;
		}
		filterChain.doFilter(request, response);
	}
	
	@Override
	public void destroy() {
		System.out.println("Filter01 해제...");
	}
}
	
	
