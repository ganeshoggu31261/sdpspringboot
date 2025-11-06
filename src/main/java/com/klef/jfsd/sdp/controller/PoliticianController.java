package com.klef.jfsd.sdp.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.klef.jfsd.sdp.model.Events;
import com.klef.jfsd.sdp.model.FeedBack;
import com.klef.jfsd.sdp.model.Issue;
import com.klef.jfsd.sdp.model.Politician;
import com.klef.jfsd.sdp.service.AdminService;
import com.klef.jfsd.sdp.service.EventService;
import com.klef.jfsd.sdp.service.PoliticianService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;


@Controller
public class PoliticianController 
{
	
	@Autowired
	private AdminService adminservice;
	
	@Autowired
	private EventService eventservice;
	
	@Autowired
	private PoliticianService politicianService;
	@GetMapping("/")
	public ModelAndView home()
	{
		ModelAndView mv = new ModelAndView();
		mv.setViewName("home");
		return mv;
	}
	
	@GetMapping("polilogin")
	public ModelAndView polilogin()
	{
		ModelAndView mv=new ModelAndView();
		mv.setViewName("polilogin");
		return mv;
	}
	
	  @PostMapping("checkpolilogin")
	  public ModelAndView checkpolilogin(HttpServletRequest request)
	  {
	    ModelAndView mv = new ModelAndView();
	    
	    String email = request.getParameter("email");
	    String password = request.getParameter("password");
	    
	    Politician p =  politicianService.checkpolilogin(email, password);
	   
	    
	    if(p!=null)
	    {
	    	HttpSession session = request.getSession();
	    	session.setAttribute("politician",p);
	        mv.setViewName("polihome");
	    }
	    else
	    {
	      mv.setViewName("polilogin");
	      mv.addObject("message", "Login Failed");
	    } 
	      return mv;
	  }
	 
	 @GetMapping("polihome")
	 public ModelAndView polihome()
	 {
		 ModelAndView mv = new ModelAndView();
		 mv.setViewName("polihome");
		 return mv;
	 }
	 
	 @GetMapping("poliprofile")
	 public ModelAndView poliprofile()
	 {
		 ModelAndView mv = new ModelAndView("poliprofile");
		 return mv;
	 }
	 
	 
	 @GetMapping("polilogout")
	 public ModelAndView polilogout(HttpServletRequest request)
	 {
		 HttpSession session = request.getSession();
		   
		 session.removeAttribute("politician");
		 ModelAndView mv = new ModelAndView("polilogin");
		 return mv;
	 }
	 
	 @GetMapping("updatepoli")
	 public ModelAndView updatepoli()
	 {
		 ModelAndView mv = new ModelAndView("updatepoli");
		 return mv;
	 }
	
	 @PostMapping("updatepoliprofile")
	 public ModelAndView updatePoliProfile(HttpServletRequest request) {
	     ModelAndView mv = new ModelAndView();
	     
	     try {
	         int id = Integer.parseInt(request.getParameter("pid"));
	         String name = request.getParameter("pname");
	         String gender = request.getParameter("pgender");
	         String constituency = request.getParameter("pconstituency");
	         String contact = request.getParameter("pcontact");
	         String dob = request.getParameter("pdob");
	         String education = request.getParameter("peducation");
	         String party = request.getParameter("pparty");
	         String previousPosition = request.getParameter("ppreviousposition");
	         String presentPosition = request.getParameter("ppresentposition");
	         String state = request.getParameter("pstate");
	         String password = request.getParameter("ppassword");

	         Politician poli = new Politician();
	         poli.setId(id);
	         poli.setName(name);
	         poli.setGender(gender);
	         poli.setConstituency(constituency);
	         poli.setContact(contact);
	         poli.setDateofbirth(dob);
	         poli.setEducation(education);
	         poli.setParty(party);
	         poli.setPreviousposition(previousPosition);
	         poli.setPresentposition(presentPosition);
	         poli.setState(state);
	         poli.setPassword(password);

	      
	         String msg = politicianService.UpdatePoliticianProfile(poli);

	        
	         Politician p = politicianService.displayPoliticianById(id);

	      
	         HttpSession session = request.getSession();
	         session.setAttribute("politician", p);

	         mv.setViewName("updatesuccess");
	         mv.addObject("message", msg);
	         
	     } catch (Exception e) {
	         mv.setViewName("updateerror");
	         mv.addObject("message", e.getMessage());
	     }
	     return mv;
	 }
	 
	 @GetMapping("polisessionexpiry")
	 public ModelAndView polisessionexpiry()
	 {
		 ModelAndView mv = new ModelAndView("polisessionexpiry");
		 return mv;
	 }
	 
	 @GetMapping("viewcitizenissuebycons")
	  public ModelAndView viewcitizenissuebycons(HttpServletRequest request) 
	  {
		  ModelAndView mv=new ModelAndView();
		  HttpSession session=request.getSession();
		  Politician poli=(Politician)session.getAttribute("politician");
		  List<Issue> issulist=politicianService.displayissue(poli.getConstituency());
	      mv.addObject("issulist",issulist);
	      mv.setViewName("viewcitizenissue");
		  return mv;
		  
	  }
	 @GetMapping("updateissue")
	 public ModelAndView updateissue(@RequestParam("id") int rid)
	 {
		 ModelAndView mv=new ModelAndView();
		 Issue issue = politicianService.findissue(rid);
		 mv.addObject("issue", issue);
		 mv.setViewName("updateissue");
		 return mv;
	 }
	 
	 @PostMapping("submitsolution")
	 public ModelAndView submitsolution(HttpServletRequest request)
	 {
		 String solution = request.getParameter("solution");
		 int rid = Integer.parseInt(request.getParameter("rid"));
		 Issue issue = new Issue();
		 issue.setSolution(solution);
		 
		 String msg = politicianService.updateissue(solution, rid);
		 ModelAndView mv = new ModelAndView();
		 Issue iss = politicianService.findissue(rid);
		 mv.addObject("issue", iss);
		 mv.addObject("msg","Updated Successfully");
		 mv.setViewName("updateissue");
		 return mv;
	 }
	 
	 @GetMapping("viewallfeedbacks")
	 public ModelAndView viewallfeedbacks()
	 {
		 ModelAndView mv = new ModelAndView();
		 List<FeedBack> fblist = politicianService.displayfeedback();
		 mv.setViewName("viewallfeedbacks");
		 mv.addObject("fblist", fblist);
		 return mv;
		 
	 }
	 
	 @GetMapping("addevent")
	 public ModelAndView polireg() 
	 {
		 ModelAndView mv=new ModelAndView();
		 mv.setViewName("addevent");
		 return mv;
		 
	 }
	 
	 
	 @PostMapping("addevent")
	 public ModelAndView events(HttpServletRequest request) 
	 {
		
		
		String title=request.getParameter("title");
		String description =request.getParameter("description");
		String constituency = request.getParameter("constituency");
		Events e=new Events();
		e.setTitle(title);
		e.setDescription(description);
		e.setConstituency(constituency);
		
		String msg=eventservice.addEvent(e);
		System.out.println(msg);
		
		ModelAndView mv = new ModelAndView("eventsuccess");
		 mv.addObject("message",msg);
		return mv;
	 }

	 
	
}
