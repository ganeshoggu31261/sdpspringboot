package com.klef.jfsd.sdp.service;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.klef.jfsd.sdp.model.FeedBack;
import com.klef.jfsd.sdp.repository.FeedBackRepository;

@Service
public class FeedBackServiceImpl implements FeedBackService
{
	@Autowired
	private FeedBackRepository feedbackRepository;

	@Override
	public String submitfd(FeedBack feedback) 
	{
		feedbackRepository.save(feedback);
		return "Feedback Submitted Successfully";
	}

}
