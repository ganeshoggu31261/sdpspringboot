package com.klef.jfsd.sdp.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.klef.jfsd.sdp.model.Events;
import com.klef.jfsd.sdp.repository.EventRepository;

@Service
public class EventServiceImpl implements EventService{

	
	@Autowired
	private EventRepository eventrepository;
	
	@Override
	public String addEvent(Events event) {
		eventrepository.save(event);
		return "Event added successfully";
	}

}
