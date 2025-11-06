package com.klef.jfsd.sdp.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.klef.jfsd.sdp.model.Aadhar;
import com.klef.jfsd.sdp.model.Citizen;
import com.klef.jfsd.sdp.model.Issue;
import com.klef.jfsd.sdp.repository.AadharRepository;
import com.klef.jfsd.sdp.repository.CitizenRepository;
import com.klef.jfsd.sdp.repository.IssueRepository;


@Service
public class CitizenServiceImpl implements CitizenService
{
	@Autowired
	private CitizenRepository citizenRepository;
	
	@Autowired
	private AadharRepository aadharRepository;
	
	@Autowired
	private IssueRepository issueRepository;

	@Override
	public String CitizenRegistration(Citizen citi) {
		citizenRepository.save(citi);
		return "Citizen Registered Successfully";
	}

	@Override
	public Aadhar checkaadhar(String aadharno) {
		
		return aadharRepository.checkaadhar(aadharno);
	}

	@Override
	public void updateaadhar(Aadhar ad) {
		Aadhar a = aadharRepository.findById(ad.getAadharno()).get();
		
		a.setStatus("registered");
		
		aadharRepository.save(a);
		
	}

	@Override
	public Citizen checkcitilogin(String Aadhaarno, String pwd)
	{
		return citizenRepository.checkcitilogin(Aadhaarno, pwd);
	}

	@Override
	public List<Issue> viewallcitiissues(String adno)
	{
		return issueRepository.findByAdno(adno);
	}

	
	}
