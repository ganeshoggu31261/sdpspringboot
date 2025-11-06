package com.klef.jfsd.sdp.service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.klef.jfsd.sdp.model.Issue;
import com.klef.jfsd.sdp.repository.IssueRepository;

@Service
public class IssueServiceImpl implements IssueService
{
	@Autowired
	private IssueRepository issueRepository;

	@Override
	public String ReportIssue(Issue issue) {
		issueRepository.save(issue);
		return "Issue Submitted Successfully";
	}
	

}
