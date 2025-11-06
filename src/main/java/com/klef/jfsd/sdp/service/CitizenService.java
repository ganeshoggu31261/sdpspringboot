package com.klef.jfsd.sdp.service;

import java.util.List;

import com.klef.jfsd.sdp.model.Aadhar;
import com.klef.jfsd.sdp.model.Citizen;
import com.klef.jfsd.sdp.model.Issue;

public interface CitizenService
{
	public Aadhar checkaadhar(String aadharno);
	public void updateaadhar(Aadhar ad);
	public String CitizenRegistration(Citizen citi);
	public Citizen checkcitilogin(String Aadhaarno,String pwd);
	public List<Issue> viewallcitiissues(String adno);
	
}