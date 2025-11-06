package com.klef.jfsd.sdp.controller;

import java.io.File;
import java.sql.Blob;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import com.klef.jfsd.sdp.model.Aadhar;
import com.klef.jfsd.sdp.model.Citizen;
import com.klef.jfsd.sdp.model.FeedBack;
import com.klef.jfsd.sdp.model.Issue;
import com.klef.jfsd.sdp.service.CitizenService;
import com.klef.jfsd.sdp.service.FeedBackService;
import com.klef.jfsd.sdp.service.IssueService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class CitizenController
{
	@Autowired
	private CitizenService citizenService;
	
	@Autowired
	private IssueService issueService;
	
	@Autowired
	private FeedBackService feedbackService;
	
	@GetMapping("citireg")
	public ModelAndView citireg()
	{
		ModelAndView mv=new ModelAndView();
		mv.setViewName("citireg");
		return mv;
	}
	
	@PostMapping("insertciti")
	public ModelAndView insertciti(HttpServletRequest request, @RequestParam("citiimage") MultipartFile file) throws Exception
	{
		String Aadharno = request.getParameter("cnum");
		String name = request.getParameter("cname");
		String gender = request.getParameter("cgender");
		String address = request.getParameter("caddress");
		String constituency = request.getParameter("cconstituency");
		String email = request.getParameter("cemail");
		String password = request.getParameter("cpwd");
		String phno = request.getParameter("cphno");
		
		byte[] bytes = file.getBytes();
		Blob blob = new javax.sql.rowset.serial.SerialBlob(bytes);
		
		Citizen citi=new Citizen();
		citi.setAadhaarno(Aadharno);
		citi.setName(name);
		citi.setGender(gender);
		citi.setAddress(address);
		citi.setConstituency(constituency);
		citi.setEmail(email);
		citi.setPassword(password);
		citi.setPhno(phno);
		citi.setImage(blob);
		
		ModelAndView mv = new ModelAndView();
		
		Aadhar ad = citizenService.checkaadhar(Aadharno);
		
		
		if(ad==null) {
			mv.addObject("message", "Aadhar Nummber is Invalid");
			mv.setViewName("citireg");
		}
		else if(ad.getStatus().equals("registered"))
		{
			mv.addObject("message", "Aadhar Nummber is already exists");
			mv.setViewName("citireg");
		}
		
		else
		{
			String msg = citizenService.CitizenRegistration(citi);
			citizenService.updateaadhar(ad);
			mv.addObject("message", msg);
			mv.setViewName("regsuccess");
		}
		
		return mv;
		
	}
	
	@GetMapping("citilogin")
	public ModelAndView citilogin()
	{
		ModelAndView mv = new ModelAndView();
		mv.setViewName("citilogin");
		return mv;
	}
	
	@PostMapping("checkcitilogin")
	public ModelAndView checkcitilogin(HttpServletRequest request)
	{
		ModelAndView mv = new ModelAndView();
		
		String caadhaar = request.getParameter("caadhar");
		String cpwd = request.getParameter("cpwd");
		
		Citizen citi = citizenService.checkcitilogin(caadhaar, cpwd);
		if(citi!=null)
		{
			HttpSession session = request.getSession();
			session.setAttribute("citi", citi);
			mv.setViewName("citihome");
		}
		else
		{
			mv.setViewName("citilogin");
			mv.addObject("message", "Login Failed");
		}
		return mv;
	}
	
	@GetMapping("citihome")
	public ModelAndView citihome()
	{
		ModelAndView mv = new ModelAndView();
		mv.setViewName("citihome");
		return mv;
	}
	
	@GetMapping("citiissue")
    public ModelAndView citiissue()
    {
    	ModelAndView mv=new ModelAndView();
    	mv.setViewName("citiissue");
    	return mv;
    }
    
    @PostMapping("submitissue")
    public ModelAndView submitissue(HttpServletRequest request)
    {
    	String adno= request.getParameter("adno");
    	String name=request.getParameter("name");
    	String constituency=request.getParameter("constituency");
    	String address=request.getParameter("address");
    	String problem=request.getParameter("problem");
    	String solution=request.getParameter("solution");
    	
    	Issue iss=new Issue();
    	iss.setAdno(adno);
    	iss.setName(name);
    	iss.setConstituency(constituency);
    	iss.setAddress(address);
    	iss.setProblem(problem);
    	iss.setSolution("");
    	
    	String msg= issueService.ReportIssue(iss);
    	ModelAndView mv=new ModelAndView();
    	mv.setViewName("citiupdatesuccess");
    	return mv;
    }
    
    @GetMapping("citisessionexpiry")
    public ModelAndView citisessionexpiry()
    {
    	ModelAndView mv = new ModelAndView("citisessionexpiry");
    	return mv;
    }
    
    @GetMapping("citilogout")
	  public ModelAndView polilogout(HttpServletRequest request)
	  {
		HttpSession session=request.getSession();
		session.removeAttribute("citi");//politician is session variable
		
		//session.invalidate();//remove  all session attributes;
		
		
	    ModelAndView mv = new ModelAndView();
	    mv.setViewName("citilogin");
	    return mv;
	  }
    
    @GetMapping("viewallissues")
    public ModelAndView viewallissues(HttpServletRequest request) {
        ModelAndView mv = new ModelAndView();
        HttpSession session = request.getSession();
        
        Citizen citi = (Citizen) session.getAttribute("citi");
        String adno = citi.getAadhaarno();
        List<Issue> issulist = citizenService.viewallcitiissues(adno);
        mv.addObject("issulist", issulist);
        mv.setViewName("viewallissues");
        return mv;
    }

    @GetMapping("citifeedback")
    public ModelAndView citifeedback()
    {
    	ModelAndView mv = new ModelAndView();
    	mv.setViewName("citifeedback");
    	return mv;
    }
    @PostMapping("submitfdback")
    public ModelAndView submitfdback(HttpServletRequest request)
    {
    	String name = request.getParameter("name");
    	String problem = request.getParameter("problem");
    	String action = request.getParameter("action");
    	String rating = request.getParameter("rating");
    	String comment = request.getParameter("comment");
    	
    	FeedBack fb = new FeedBack();
    	fb.setName(name);
    	fb.setProblem(problem);
    	fb.setAction(action);
    	fb.setRating(rating);
    	fb.setComment(comment);
    	
    	String msg = feedbackService.submitfd(fb);
    	ModelAndView mv = new ModelAndView();
//    	mv.addObject("msg","Submitted Successfully");
    	mv.setViewName("feedbacksuccess");
    	return mv;
    }

		
	

}
